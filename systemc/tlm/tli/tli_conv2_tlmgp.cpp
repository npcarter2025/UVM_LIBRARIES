/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#include "tli_conv2_tlmgp.h"

template < typename T>
void tli_conv2_unpack_tlmgp(tli_pack_data& P, T &gp)
{
    long  long      m_address;
    int             m_command;
    unsigned char*  m_data=0;
    unsigned char*  real_data_ptr= gp.get_data_ptr();
    unsigned char*  real_byte_enable_ptr= gp.get_byte_enable_ptr(); 
    unsigned int    m_length;
    int             m_response_status;
    bool            m_dmi_allowed=0;
    unsigned char*  m_byte_enable=0;
    unsigned int    m_byte_enable_length;
    unsigned int    m_streaming_width;
    unsigned int i; 

    P >> m_address
      >> m_command;
    P.unpackDynArray(m_data,true);
    P >> m_length
      >> m_response_status 
      >> m_dmi_allowed;
    P.unpackDynArray(m_byte_enable,true);
    P >> m_byte_enable_length
      >> m_streaming_width;
    gp.set_command( (tlm::tlm_command)m_command );
    gp.set_response_status( (tlm::tlm_response_status)m_response_status );
    gp.set_address( m_address );
    if(real_data_ptr == NULL)
      gp.set_data_ptr( m_data ); 
    else
    {
      for(i=0; i<m_length; i++)  // star 9000602021 
         real_data_ptr[i] = m_data[i]; 
    }
    gp.set_data_length( m_length );
    gp.set_streaming_width( m_streaming_width );
    if(real_byte_enable_ptr == NULL)
      gp.set_byte_enable_ptr( m_byte_enable ); 
    else
    {
      for(i=0; i<m_byte_enable_length; i++)
         real_byte_enable_ptr[i] = m_byte_enable[i]; 
    }
    gp.set_byte_enable_length( m_byte_enable_length );
    gp.set_dmi_allowed( m_dmi_allowed );
    if(real_data_ptr != NULL)
      delete[] m_data; 
    if(real_byte_enable_ptr != NULL)
      delete[] m_byte_enable; 
}

template <typename T>
void tli_conv2_pack_tlmgp(tli_pack_data& P, T &gp)
{

    long long       m_address  = gp.get_address();
    int             m_command  = gp.get_command();
    unsigned char*  m_data_ptr = gp.get_data_ptr();
    unsigned int    m_length = gp.get_data_length();
    int             m_response_status = gp. get_response_status();
    bool            m_dmi_allowed = (bool) gp.is_dmi_allowed();
    unsigned char*  m_byte_enable_ptr = gp.get_byte_enable_ptr();
    unsigned int    m_byte_enable_length = gp.get_byte_enable_length();
    unsigned int    m_streaming_width = gp.get_streaming_width();

    P << m_address
      << m_command;
    P.pack(m_data_ptr, m_length);
    P << m_length
      << m_response_status
      << m_dmi_allowed;
    P.pack(m_byte_enable_ptr,m_byte_enable_length);
    P << m_byte_enable_length
      << m_streaming_width;
}

template void tli_conv2_unpack_tlmgp<tlm::tlm_generic_payload>(tli_pack_data&, tlm::tlm_generic_payload&);
template void tli_conv2_pack_tlmgp<tlm::tlm_generic_payload>(tli_pack_data&,tlm::tlm_generic_payload&);
