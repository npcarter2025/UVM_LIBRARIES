/*-------------------------------------------------------------------------
 *
 * File and directory permission definitions
 *
 *
 * Portions Copyright (c) 1996-2019, PostgreSQL Global Development Group
 * Portions Copyright (c) 1994, Regents of the University of California
 *
 * src/include/common/file_perm.h
 *
 *-------------------------------------------------------------------------
 */
#ifndef FILE_PERM_H
#define FILE_PERM_H

#include <sys/stat.h>

/*
 * PostgreSQL >= 11 has the feature that the DB filespermissiions, that used to
 * be forced to perf 700 (u+rwx) can be rellaxed to 750 (u+rwx,g+rx).
 * There are two ways to control this feature:
 *  - add '--allow-group-access' or short '-g' to the commmand line
 *  - or simply 'chmod -R ug=rX,u+w,o=' changing perms recursivel (drwxr-x---)
 *
 * SNPS_FDB extension:
 * When a server is re-started using an existing DB, then we allow that a
 * different user is starting the DB, provided he is in the same group as the
 * first user.
 *
 * That means that we
 *  - allow the current user to be different from the DB root dir owner,
 *  - allow group write permission on the DB root directory       (drwxrwx---),
 *  - create new directories with group perms equal to user perms (drwxrwx---),
 *  - create new files       with group perms equal to user perms (-rw-rw----),
 *
 * There are two ways to control this SNPS variant of the feature:
 *  - add '--allow-group-rw-access' or short '-G' to the commmand line
 *  - or simply 'chmod -R ug=rwX,o=' changing perms recursively   (drwxrwx---)
 */


/*
 * Mode mask for data directory permissions that only allows the owner to
 * read/write directories and files.
 *
 * This is the default.
 */
#define PG_MODE_MASK_OWNER		    (S_IRWXG | S_IRWXO)

/*
 * Mode mask for data directory permissions that also allows group read/execute.
 */
#define PG_MODE_MASK_GROUP			(S_IWGRP | S_IRWXO)

/*
 * SNPS_FDB:  Mode mask for data directory permissions that also allows group
 *            read/write/execute.
 */
#define PG_MODE_MASK_GROUP_RW			S_IRWXO

/* Default mode for creating directories */
#define PG_DIR_MODE_OWNER			S_IRWXU

/* Mode for creating directories that allows group read/execute */
#define PG_DIR_MODE_GROUP			(S_IRWXU | S_IRGRP | S_IXGRP)

/* SNPS_FDB:  Mode for creating directories that allows group read/write/execute */
#define PG_DIR_MODE_GROUP_RW			(S_IRWXU | S_IRWXG)

/* Default mode for creating files */
#define PG_FILE_MODE_OWNER		    (S_IRUSR | S_IWUSR)

/* Mode for creating files that allows group read */
#define PG_FILE_MODE_GROUP			(S_IRUSR | S_IWUSR | S_IRGRP)

/* SNPS_FDB:  Mode for creating files that allows group read */
#define PG_FILE_MODE_GROUP_RW			(S_IRUSR | S_IWUSR | S_IRGRP | S_IWGRP)

/* Modes for creating directories and files in the data directory */
extern int	pg_dir_create_mode;
extern int	pg_file_create_mode;

/* Mode mask to pass to umask() */
extern int	pg_mode_mask;

/* Set permissions and mask based on the provided mode */
extern void SetDataDirectoryCreatePerm(int dataDirMode);

/* Set permissions and mask based on the mode of the data directory */
extern bool GetDataDirectoryCreatePerm(const char *dataDir);

#endif							/* FILE_PERM_H */
