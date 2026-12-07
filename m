Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636148;
	b=fKryJJ7LItD3OqZhjwTUDzwGQzzYGTBnt/oW+SvT98OBb5BCwoFoG4j/OMzb9GCFHr4j
	 cheV5eDhaP//moa0X9pmMaEJzD7pWfEtJSBIqbbfleAfwdmN4UhZV+iSeok/AHKG7WWaC
	 Z7gx7aHVw9XfGckGxczn5FqSQaRgTyP7FMGxpeIpjNuuVwfxaK641TAmQ3nSKciYfPGyw
	 8xajP/Hcvd5GWRSm4l3NzttKJ5qwX6/YcZ0aFmFrhITkXvmF6HoI8pK3FyY/VVgNAE55h
	 3R0WhaOc0CNqFHtJSCvfOFWjbLpLCEpxOn/wZqGcNVwp8OhWnhPQo1cXa8XP0edYs3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
	b=dKVzvX/4lahZ7Xve2P6k8McL4cQbAG4ugobanz/a48QnQtDHxAu1IuAt0r7K8DcEnJ8n
	 3OX6fkzeaqohoRsVYWaGpjYd5QDSbIt/YRLkjoWi7dYsr8Fgdc/eq0FwzSpZHB8lejDQW
	 NmAF4GXj8Mjvd0RW4vnVcaf9sxhxyLBSuhEZxWFIflUW8WDVphGG/7+VDwn7BQsOrj79i
	 qpxL4E9Wat0tgatvvq2S6J8pLpT/FRp3fpRtO3eJ2sUjkq/VXwPcCUaL/wYb/rTzYN/g1
	 C3fwvuU6IJ/E5GI4QlmJRlqO7BJS6Gi+kp0tmgIxDfzS8Zh+hQ0U39x32O14ZL4UxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CISaICmY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4226606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4226606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CISaICmY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jtt43274712
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=; b=YGXY5CthpeOazf/6
	OYwOk2AhbFwIREZYdj0eXPeY0z3ZEtd+bksl8Cjeg9F9uA5ij8bU1hlLjec4+X+I
	6YXLnEDFA+KgOclXlK5AXNPiU1D2IhKWwbTToDRrX6VGWXMGt+w0QyDknHPq6Nb2
	adYlTfRIiMHECf/JW2FpEK7b0Nfa2n7COzFwrVZSp3McAgZEXuNbLnmI26WWOf4s
	Fc8uEavnxRBhzZPC6ldTftUnkrr/o77chqpm4tAmgdcNAiMZJTM9NwrkSciBIT+u
	pJLbcjxAlHEaj4QhuyDn06jgMnBG+O6ntCbAYFe6nUjrHr7lW+1beVDM9K7aq4o+
	5qzPbw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xwm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:35:46 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1405fb451so748170a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636146; x=1797240946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=CISaICmYgD3LEWbeFdCWO/q4VYV8H5vigfstE5dxmlIkbqfRZmMDQJOLs0SE6C117K
         cW6Z8GFLRuNem35qKNSErpbyGg0oFQTRNRNtgtd2lc5qWbDh/MUwjNphitkqh7S+dh4D
         aZQ0t2XJHA9ubNeuTZT9s+WeQe5z0Y5DlKp3KgUNkY6ti3z4J92XEUXb4p58Oyi4WPOy
         +ZXWyP/C+5G+p6ZFgEeUx+lhVlwZzQ4z5J0T22IbnGGzPuVArNfp2K1TuV8+a70V7rgJ
         cyYpy44I13dOvs62/9yo7drr21yQEol9U6bXYN1SkPfkM/6fnt1NoukrO8xr5yI7Xczf
         P/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636146; x=1797240946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=ca8TdrfKBiMcAb+xPVzfZNmwYvicFmWAZqaxpvU/mRHyR6Oi/96sniSUXz0RJFa+Wr
         xLvg9as3fVxbemlV7PG94Y0N2Nzx63jgTXqi+grDNTsslc9SXujxJ/eLShVdlBO/9Hxj
         w0KGMRog16yzLNUDMxFe9jFjlitbZiSeD4vMxobxuXUW3quLiOfmjkPQqfvxEZVGk8DJ
         O16yFSxQl9BxS/wByMTUgfrhjiLhpUDwwCbxZqbWNWWjGn8FyZcdQ/R28F27QCZ7Qb30
         7ciRt90jeiwrBc/1ReDTodrAW/z7vOoJI8aFIIwaesiBFbPoj3cgLnOP7uV0x8sbNp/3
         WgnA==
X-Forwarded-Encrypted: i=1; AL+hErGyRxg4I91DT2g4MvVmoTF9A7c45fUX18VyuFdYnKXR5hRJ+Vwji4VuAcqwEA4LCP3Mccu3cxS9u1xH5yuQ@vger.kernel.org
X-Gm-Message-State: AB4q+uG8JV887XQJkxZd8Tl46vtGzczuwpC7FxCY6OIARdkMAgglzHea
	ArTC99aeESRZVwF0y0IDL32sC77rAt9RNRAamO4BkWSBhJ7lMMnLgiq8r98sPscWJs5iKHqph4l
	oBn+o37yDQpfwAhRQp/2zsMtRIOTQMjKcWIis7UvbdB4PWDbQVGPnv/EUsAml1FcSdFcr
X-Gm-Gg: AZFdTZcCfJQ7t/69CUJ+MtPNgGHfPmVqGBc4AMzrK8NwVFdnjn9zFmdeNPPCgaAHG3O
	d3x6fFMwW7WfDE8z/MMciZao3VaR94uAk3sDqwBt/tvjTQn+DgmcaGCYGY8OtYtUU/hfPTxH8LD
	UHzb3BuvW5b3XfJPjG68i7+qbMxj47FsDt+kYOX3uJ8kacLtZqouIz8Qi0GFPilqKu+r/mLBMnA
	devArmwcy1WYqQ3MYqiczlH0FcDEXbR6T01Q4c/dtcWUzVj2x5RwX7RwScJkZvBBuKyH+UyH7r3
	/+0+cRyTKMsRDZQeUtZGLUbkYz4yfagNvUqnMi8t57rdtIGOeD4gpqrr7NyDf+6iaGoI636+d8G
	HUyiHPf081fyjkrThzafs9fni4+FtadMaIBJR2GOhPo7eFTT94h9PpiAuLXnDh1M+ROsp3MJomX
	xmGA==
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137595ad.17.1796636146121;
        Mon, 07 Dec 2026 01:35:46 -0800 (PST)
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137455ad.17.1796636145679;
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Received: from [10.219.50.126] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm44963435ad.62.2026.12.07.01.35.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Message-ID: <4ebf1954-75ae-48cb-b6c7-5320b1800558@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:04:38 +0530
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
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
 <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Language: en-US
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
In-Reply-To: <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 8GxQ0WMVUYbm_22obm3LowiWyyP1y4Nb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX+WSC/b5PTHNF
 RksPFRAs3/XcGdoLb78MY9fP2C5uS3WGTadN5SgF9AIzWWnXBayT1xBOM9gR+crmiURollNTGSY
 3qhqNgsksLT86JWgMpUBO/L7BPxCKcI=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b167df2 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=V1-wt2J2GonCyJzUp-8A:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 8GxQ0WMVUYbm_22obm3LowiWyyP1y4Nb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX5lhF2yHQdzHT
 Yt0t//zMF3+kGvp6pC5rYCsZXOyG3hNuE0+BJkkE7LHXA0dIqi+fZT6P/U3bSMfeWb1zqTaCIWQ
 dUMoTzjGSeqfgZqxa315oHxsu11Loy0o0gGd30vvzD2upzbqaZHNL5HDu3NY0EKC1+caXlodvXa
 dRwKFA9S0JgcPmMwRDB/inWRztnbRtr+Cc7vXxfjffFjEDbmBx+Ik+wnCzuTLB8jzauPV/LrLTP
 bcXK0YE2N14oWITWJU6Cl2fL/Ur8DuX0hN8lhyKzrEedkuSXUUj53RZ3jT7ONASDIijHnykpukU
 o7c6OUCc4Zvnc8W2dJwNph3AZ5+fs/uqgUFkZczCN8Wgz4WRbmNd4zn7e+xIg8zjejhxc1NvGA9
 yGwKka51mu7gwIGSdIfb0waTHG06Fb6w9W6rFDba/dUHUF08pDyC7KuljZ7Igi9OVrlB3ePorSl
 WYm0KlIfKBmuMHDbp4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028



On 02/12/2026 16:04, Mark Brown wrote:
> On Wed, Dec 02, 2026 at 01:25:08PM +0530, Mohit Sharma wrote:
>> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
>> configuration its shared memory is assigned directly, but when Linux runs
>> at EL2 it owns the apps SMMU and the audio stream must be described and
>> mapped there. Using the normal translating domain causes context faults
>> because the firmware consumes SID-tagged physical addresses.
> 
> You already sent a v2, if there are changes you need to send a v3.

Thanks for pointing this out Mark. I had already sent the v2 series 
before as a reply within the original v1 thread. The series linked below 
is the same and does not have any changes compared to that earlier 
submission.

I sent it here only to correct the threading and post the v2 series as a 
standalone thread. Apologies for the confusion.

Thanks,
Mohit

