Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967284;
	b=SpL8nTC4lpbPTiN2HuT56i9jgLDElPeZvEUyyfGfWyMml71BoH8CUbYv3Gb7268Iwem3
	 uaqUEXdyL/Jh0cFd43boTfPaugdSRAt9xjoULFwzVHTM8/iiwx18WXwl8DPseePfSud88
	 oNR/IM+qxtnM5iPWSJq9qgpQvFp5aRIPmryoK+SgyDQrP6qRY/5szB4XaFjxibIGNfncb
	 xLlIF5nby80/j8wdKT/YIPY4rU1r0nZHCPGJLsUotnNOxRuiRD8xsKh57ROv5PWc0wWb3
	 BABw+63DQrma0t+YsCZs2VnbmdSOzgi7JDcLzsDRPU1/KSF3iLIF+6LUzxEaePFJHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
	b=36zBdHSaRIW7JLNdjm3JKoAQArvpI1sIaNHopje4CzdgDev7DecvQyWtXvr2uM7CwxkT
	 CttPexWLghMBDWS3r8aI1QdHQmBhJawRFi4CssvSnuhlFVcBzAXe2bDcuywJUYWRpFn/L
	 YHgkaKQL0Ig4p2u6mPL4q+1a1wtl31atfVhghW5pGupHQrjTRBvTx3s4ODLnEZb5L5zLN
	 +owjlO0UBilwgkVN/joKQk7PQvLsw7ROAGffxLIzg0t0WjCu1YYOUF7Qk/o2bAzxpO39S
	 4FKBtIb8zKFmAqmeFit2CG1XbYL+q+GQMsUYRQn4cnFQvV0srJ7mbY77mMQqjjMBGpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WY6AX1Hu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cmlGfgqB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20055606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20055606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WY6AX1Hu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cmlGfgqB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uF3G3730628
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:34:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=; b=WY6AX1HujXOlMcDB
	9yhoqjBxW/cWdFTUHwT5yjUvdUZgiuQY4DXSmi1Oc9wBDyDgyfvWwArLPcO786Yt
	QnGpwzsaLHoaTBoN8qpQBS7vJcC1zVl6/VY8ZFXX8TjAO6VzBUDyDVFsgqJwVhpZ
	rpqKtHalHcYiHLY7Ocz29OaTaci/BpBulMEsfMyJ93CF48NURueAece+yvzfeFD9
	GaTK2sco4ZE4zaJJhMhSBFIJUrykP4TUVrX5BM8s0cobWcJEqobQabA/CRtKMWnT
	4/RflD+w5sHtew5uiZvfbvayUi65ScBYQhRHm8Qn4Yu5swz91rTl9FdgoPHZma96
	nk4zfw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdbt78-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:34:43 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so757333a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 21:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967282; x=1797572082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
        b=cmlGfgqBV02f1WUeeS2gWRPcu+dJH/uqZhpDymiEMuSOifTS1cZGmjXLEYk4+5QLKi
         DTT0iIMAppam2Ni2ep7dpEry/5WEvrwEEyCI10SF0gnETiVmvHW+53OEXEIU/8X+1XIR
         kvfXTgC3rp4cbB9OldX61cCU6kXJc1C/hn9UjCMkRLF1HsnIStVW6v4zsrl12WNrlqtM
         XUIdc5RFpAwskHIyqpa3e366tMiTJqHgvZXSEaPg7qn4tYsvu8YyjhEx+3ubJyt8bHZA
         JovdjdkSeEwGE38SePkyp36pjePIaVntCOJ9NqUv3wL0Tkxc2ayunv0hghqHL79yqX05
         kLgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967282; x=1797572082;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
        b=0qq147Fg/181ePplHVXZZkh9oaInuos4wAZ7eH9QFG9vcasdK7K4QOoBs8z1uKcp/E
         pIUIwkEKVN7nF3nn5E5i7cbvnGYfSm/s/eSTIL2r+YprDJt+M7YrpAkZKClTCYxwtGdM
         3v63Z0muYSkXEtERXavl0CbM0Cx9EfzKpTW6JEaBOMQwtDyfdpgclBi9KFZsNNzmfxKy
         MSb8rkOGXuEdfiErFfmY2b9Ky4j+3keZZRP30qMpzXKaEXlZ0XxyfIEn3aKIQ/H0ihSi
         Kp6dBIlee3+12/0gLwOe6VTyBCh+rzJMQFstOGbYrfS02b7HZCb3xe/Y8/yj2LGQ2nat
         w2kw==
X-Forwarded-Encrypted: i=1; AL+hErFahNmfRBb9XMeLz8stJ1LZMtMaUi/u2D4x8K7FiKv4DWltPBmqAEpJsI8uhNOxnq3L91cP+Lbuoc2V6aza@vger.kernel.org
X-Gm-Message-State: AB4q+uF/7w1Z52uBoHFh7MlOnM0SfGm77lp1z10ji+RmcJfzUwAjZMyb
	8tVBtQrpK//kSCLBj3i6jWiKdMWWYMOvy6VvKQr+41xIqIgAjsLyu7xH6jqW/HJsX735ZPpySJ3
	4omZWzyjr3CRIIK7txn/ZpiKT0Pazdbm/zoIJiGdVOPr4RWLnC5oK45fsafO7geMNZSAo
X-Gm-Gg: AZFdTZcY4myipLZq+nYyLFuN5diN0We4zYrzOrgAUlM/OQCAOUGkhkzhFJxRRtN3/zP
	5UEKTQE5LnkpJTQopH6eXetRtL4C+V/FZkY/THbH1y/d0Lepif6Pz6zPmIxeaH7cUBiv/YK56cv
	ej1v8ufddRFZ0JwsC+HTsL3/8QCZyRh3dNWdWUHdWrDX+u9DBsb0me72ajizFR5DgQ+1bhHDVBN
	oGLVdCIn9mZMUr55oEe+XSoDU9iJkbI86Go1cDCX74kaNX204t5v5ZuuRrVkvJPs3iPGfxkKS9W
	r9+dG+Dor+zfrSMJ7Z9yxzEc4V1Sb62mgzD/L7Ncp+348aC4n0ODiE7SwnvvS8xiKxyDmjR2Mp/
	aqMAKCBRwAQ1LMG66jLNTr0ABPECahA93EXBNUCOq7SXf9xPCTi8yJhOsinlI0lPXOGUV9b0ntE
	FU
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr1340582a91.27.1796967281611;
        Thu, 10 Dec 2026 21:34:41 -0800 (PST)
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr1340556a91.27.1796967280980;
        Thu, 10 Dec 2026 21:34:40 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee535bc1sm811898b3a.3.2026.12.10.21.34.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:34:40 -0800 (PST)
Message-ID: <cce13e40-dad1-49e2-8f42-ae2190fd1be6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:04:34 +0530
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
Subject: Re: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and
 Maili
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
 <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qGgGrar8UgPME4fWurFebhFTLbsb_Gzf
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b8b73 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Lxt2x00cCrbBT_V9EYcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXz5c31BsX85aJ
 23UIb6fVnOZZWyqQP4+/N8JdPZskZEng3L1/dlyZ4YqTqEBly8GnoZgaQpEyhzUsN7zG2+6r9rO
 KaMxvGW39Xww+32jeQaNNZU0FQKnSyo=
X-Proofpoint-ORIG-GUID: qGgGrar8UgPME4fWurFebhFTLbsb_Gzf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXwhqcup1svN8I
 iuVLYdpYL4WHEPzvt9KMTNJ5c6Rx1423C+08EcJLw6+O6CZ08KbH+89eqYkswGc7HMDoDQ+QS77
 Dre4I7DNZYrVCobbSGuQEz5m/wyw7l/bLR+ZqZ+WdmetlfX+PCagQhcHC0TLUhzyCqtqGVIMx5d
 KhinGKES2t4Qwgn+94PJP4K/BgXeEc4Ew/X8+SoeymG+kitT8vbwPXdSneDfFpe1h1v/L+ogrHB
 +H8ll7UlWV3mOZfs1dv6g7gbtYOpcSCgvHtvxk7DU9N4JjeWSoYUdIxQz0Jqrxaop55DsE9+AjO
 4zG3awd66SMjX3gGrcZX6MvdzdtXd07+evT4WL9V7vJODjo1+GTs5JhGvNcqg7ykJwLywxQSg3A
 CH30xp1cXl8aiQVQrjX8GcP7kfpXn+Sq2EYLdwnconHO+kWuWYUa/3fkRF9BwaoLXJv34GwcSUb
 ULM8IxWSxQyBC0QYkVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021



On 10-12-2026 20:02, Tyler Baker wrote:
> On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
> [...]
>> +            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;
> These are the Kaanapali example's interrupts. On Hawi and Maili these
> lines are ESPIs: GIC_ESPI 665, 667, 495, 669, 440, 497, 500, 521, 670
> and 441, in the same order, which is what I used on the Maili MTP.

Thanks for pointing this out. DTSI correctly describes this correctly. 
https://lore.kernel.org/all/20260923-hawi-maili-camss-v1-7-cbbb42e534ef@oss.qualcomm.com/

Will address in next ver.
-- 
Regards,
Nihal Kumar Gupta

