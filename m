Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102126;
	b=LvCGUP5XHlaUhApG3cV1s+JUAfmnkDK91i9L2K9fB71U9Bz0XzleMQtIj9nV4BZohQW5
	 PvybtTKEBdiiMp82e7hYFjuDT8/YxlSgBqpELLFThnmtaQjFLgC149V46XYSQBoVILcdA
	 GUJfEmEFRU/owdkWYGR6lj81gkv+slQKLeNet1UqbCLIh85isd13KFciGWwGMgGdbmfxf
	 KjOEzGJyRvQFwBEMQk1yOTTXuZKdvaNz18V+3HOnPPJqK62CfF6cZTDiLbh7BYtYDajsy
	 Z8lyBdYXU1gZ5zyf1UGlCxlufQT1i9vIkW3b4OXnn0Er8paE/gmqfMy69gOfPBJntGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
	b=rrW2Zs2MqIYAQ/EEaxJuYjO7laM+i5TqyHVU3OVY6b39daH1NRBDHL7TGfidYk4rUTu4
	 Ii5TBXZvd18+oFIryo1fQjlKZedPwetVZIfYU3qBOOgBfbVzXHA5Bebr6PlrJR8PpiufK
	 sDRvEf7TGVd+eEro0mjalYx7hM8yPeJgadtN65wtW4N50/YJILgVulJhI+6WjypliIxeX
	 8h4CUMrPUqTooOqLkO+k8KXZjlNy38Q3fpLPjFRH/PFt/5XWpYH6rsCmylR7Mfsk48YWB
	 c4ngCeme8GP3o3u/h4VeUalt14j1FKLPK96nljTHv0aeL59/w/cnp5g37xmxnsYjqnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyiFWWai;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4ioZ9P0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AD6606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 05:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AD6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyiFWWai;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4ioZ9P0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Lb7R1946987
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 05:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=; b=WyiFWWai4rfdGgdf
	Jx8K6kErIMltNOESbNNqTpAX3rMXBVwMTM9zvsqa5ON1nrCfdWdKLOfglpCILnjh
	OJ8LQzWhaxaD7jLuNVoFt6RHmSHcH5O13oX1MeWF8D1HD8b9zjq9I32W7W4im5KF
	+7vsdnyErlwnZsaq3n2kNGjqw/fd+HhcHo29iAVysc7uUhYpSB+MTefcBZ5iBhM4
	GFy3ukZ7OsbnUumswsCJLb59MR31yuJdNmFM9D9CfEpvj++VFFCu8cT/p8EA1KXq
	2ZEOuK3TQdPAFYq3Cabsgaj1juQCmWbqSlw1cOAMHH6lTs1k9SiB64HqFGZFXGkd
	o+qKJA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtkc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:15:24 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1485115a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796102124; x=1796706924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
        b=J4ioZ9P0/AP9kq29/eQkwpJyp/eQ9cE0QHODBMGcnLDmsPBE9EhL75SyZgLy9CGIwx
         UZwQudAfJozwjYPvNbn1GHqB2te8VRhC13n1VEUElXKK2/qwfdnSS41m2MDdE9adag2O
         wLWalpus6MPQH26VXTEjb3vHpHP8AJHR8svS5GmO3vwYdGBNL9JXfTEcjrFIiVBCBbFA
         1ljICs/+nD2iD/p0zgZQdGVZoUi6kNYKPme2hs1gQebG0Rknzyi0HpTF8yZ3hMldGYfm
         sOHJPxvs8fzaoTl8k9KTRaHek7Ginm4t0d7iZJh/tAOTr5hSfBxcHhBMWpd3iOYR2FSg
         Qm8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102124; x=1796706924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
        b=MXX/4i5lzUJ7For4kLWP4bhh5qh4u81YuXZxHSify1swD2ggW10ekJF5B3+z2PYbRc
         UUGX7eXSPKteSEyHnS7daswORGUL058oF73TcydSUcbuNPBud56vvXFa/fSijssaVZXr
         znsD3niTdF9CP+w6NfPtUn/ApgiQtinHFQlt/zLEABpG5C7Dwh3hjqQKV/7TObAlqST6
         wVbpY/OtlitBDarQDbSI6JflFzUa/Eu61ZMSWbVGTm9FLGRiZEToW/t7E0WWLoE0OoIQ
         hexsdivPh9TL/N+xhUuWHwS9lH+nUUW9K96T+P0kISAUNMAihmhaMjtAl3flDpkkIxfI
         lobw==
X-Forwarded-Encrypted: i=1; AL+hErHOwc7VYe/OSdXlJLM3qnsoqQIV83gGjmPkOYXfHebCkl0VDmLhtsJJuVTgfTdqAl6JzZKIFNUBJrslXkhL@vger.kernel.org
X-Gm-Message-State: APuU4Z9GOdovTHhMAkt1vwpdKRYfabgRQaFnTDiJphGezUNaH16hRauP
	TrGd2hoqoEcPS1nbYFyj7jNmrYZtmapLlCQTm26txmY/3NRdXP2VCWKitoailp2fYatG2FoZjLe
	b0mJ9oSCJRKeMpvsN5GJRC0mttgkRpbQUOqfbJHFhuJTyq6FIyiTDaiCsXZYzTJ2Si3fU
X-Gm-Gg: AZFdTZc5grUfOzlzjiaUelzMKNm0aExLawk1M2zqWgkXzhLfGrmKwtH8trVOKVi/rgb
	zzRsQHvR4kzYcJsJrYTnrgx+gq1DcvHdb4WiGFxtdYOBQSxIZpDTpGV//0YZQYrJPwtebX8yfvE
	HXihEpKA2wRz5mrHEf9HBRhX/3zxBJiCZ7gaBq/S+nQxaWAT0fXsfwDakHsjsdTZcZWioWnN+/w
	IUTaJqR2dj6lRdByqaNVhuwE+CRMNsRbJ1nxr0+X99fIPBLTOsqB3oSyl0WaVnHlbvdsuW4/eRo
	T5gLm4JhdijdV7wZxvDVemkgAVyqopOW6ooE4EWpt0x46opFJVDK4ZThKyOoXLf+zCOjFZaCOeo
	53bbOdL+5JU1IrpgWPAiTkh7q6Ckfm7Il8JFzWhg7htW7+8kH53qxqNkVYu29iIC5+i3v5T95P6
	et3Aw=
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b41c95967emr36994987a91.45.1796102123977;
        Mon, 30 Nov 2026 21:15:23 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b41c95967emr36994954a91.45.1796102123523;
        Mon, 30 Nov 2026 21:15:23 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm56597090a91.6.2026.11.30.21.15.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:15:22 -0800 (PST)
Message-ID: <6a053fc8-d646-418c-b885-23876b617921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:45:18 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
        Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
 <aw2nAsAvYvMolv3X@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <aw2nAsAvYvMolv3X@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e57ed cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cmcjJ67XBXA7Fmqbw2IA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: BtCisqZwIDHfbTHsfCU56D-wQ7_tDcXd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX9egvLCJugyDa
 KWDUaF9aKPeC4iGFYbnWA6Tl1U7qYemo1RhPQK66CsuG+EAQpyk/ouKofeA6K+QLWHPvY323cgI
 +A73+DVnSxVcH7m8pX4s6gY0AzmLS8c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX5N6ZJhhWQO1Q
 EuVPlw+Yua2y4GCRj29McO5unMVfFLuTa4RcyptEPoj6lLTbK0RLIxhtRa4sAqyxFDfe/Rw8gY1
 O33WGKwR/uvZe4YzzwlBLI8PDUdgSbbhMEpEhta8WvckcplJ1keaNAih4AVwxdtOqgzFTs0h6nu
 rIxwIzTTiN/I+trDqm4Ow7hsOCcwkqXWpxSDDy5Pk4aQpOQZDCPVHXzI0kz1/2KbqSbDvWawgLz
 7AUMRf6HjJt3A7YRUgxVApOWqhoqXxAR9Fhky907c1Q0YptQqjOnufuQYLr6WqbYbYtyXTc2BCp
 c79KYD5ApEJgIKem/Mq94Y9bGM2ymu3VZjA9PbNlLF+f6+75ZkxJsFs7FJo2GUylvDS/Hnrc/Jl
 coL+/boJ0XURXlmj8vvSm/CjyTP4hvtte7ggHSigGMyfJK+NU+wWZyUYsP4gJ/VOktjRZhxuXZi
 xS1Jj4eTRVgCAPLt1pw==
X-Proofpoint-ORIG-GUID: BtCisqZwIDHfbTHsfCU56D-wQ7_tDcXd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010020

>> Hi Jens,
>> FYI, The dependent series[1] and this series both are now in ready to
>> pick state.
>>
>> [1]
>> https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
>>
>> -- 
>> Regards
>> Kuldeep
>>
> 
> I thought that I ack these and they get pulled through tee tree? Not
> sure what is expected but this looks TEE patch dominated.

Hi Jarkko,
Yes, you R-b'ed series[1] and this is expected to be picked from TEE
tree due to the dependencies. Likewise you highlighted in older
thread[2] too.

Jens will be able to collect your R-b tags while picking the series as
b4 will auto populate it. If needed I can send next rev with tags added.

[1] https://lore.kernel.org/all/awBEwJf3CIjTvtid@kernel.org/
[2] https://lore.kernel.org/all/athuhfkfGPZp_YXT@kernel.org/

-- 
Regards
Kuldeep

