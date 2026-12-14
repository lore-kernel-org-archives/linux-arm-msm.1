Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261018;
	b=pYiJ+aQyTUKbsw7pL7WVNiCA1Dg2NsEwDn1vxs6Ztiq5bpgHhbERYxxVyFa5w8gOx3i5
	 l7e0AOKNAnwr1+lFBo9xsAsz9ydEqfTEW0Yp5mUkt0u6dH2px7rJCond2zdemofMJcpUq
	 Yi9keqnxlvsIC7r7ijQ6EaegUGkwcqowy119MhBTheHv3YVst5LI+VNqsewsTsqimmRb7
	 O3aJuY62FnrtBEdgbs9vAEb5mKEOTI0oGyPV8lbEwDCFQMaBhy/q/toF6NQpDaCAGqM0E
	 mwUrm0sTuEfDh71CFkWt5v0JosM2Ljs9Cs6mhszL+GRxoWasJrwzbYWHu8ydNNBx70Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
	b=aq/qYDiGSNxUUD3ivvDSFzlr3zoZ2J0x4xHwfgESX+b7Qzek5YxYvziR0LFEq+upnSBR
	 /NrT1lmEQUw0tNVhr2sjVKODmn5R4WkC3hwj+xoix4KVSSOxHjp3lPfl7+DbqAZFMv6J7
	 QR3P3sdq6y3k1OqMUDVYIj7Gnc8lLRX6srgpeT+OkqOb524bkkNq8+CGSeefFazr2p1yo
	 F4HhUGTvb168rE13OAb9mVahwrK5yu9wmXoL23QSQH+1rZUGY71RaC9xItu1rNCY0cTCQ
	 6PLb6MvCZNovdBvtsnXX29ZDVj/LU6rGCYV768q0Z8WyQzDcKag+ZTHWBXXpAy4B3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdzEuIW9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67078606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67078606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdzEuIW9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvEN1132240
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=; b=MOLaSiRqRvdgoVt8
	yMkMyKSUP4SE1eqhcjGi6a1Om53Gh+puC3EaUVTpSouO+JuVjaUEm/JxCmidRTLa
	brH3HxVshqcScjdpDARvHx8+JU7vKDxXGo7ywWBZHo7KcmlrjIDc7RvAd7GON/jM
	Fo8WAlLOSW+M6yUl2375ArjV+IhilQRKkAqctIXnAvL25Iba3ojl7ara6KZFtRv5
	P86NX8VtJDaOV/nuAeEHAuuAEp0ZXcmuskSngYtVuQAHcKnsiwjSZ4RoM2DrTeEd
	WMYaN5Ef2OCzq7eKBjXj7ZcbpjxCR8E2Y/3jGVxBmH4geiOT4BdJaoC4ceIag8ia
	8YJsWw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphew5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5714002eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261016; x=1797865816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=MdzEuIW9tmKADgDO9mmHQLNKT14wbX5IYyeY3UsB/5Ox2UMJ/ccWrbEi4fiurTOpMs
         Vh5MEVFNIaX7ui7AgAthDSkS+6zrs2SlEnzpe7IhffkMO5gp1YS0zXlcd4EWgzQ/0e/R
         7l0txEC9Pu1F2phSdlHqPJtf3OpwXlrQbaTVHeYpJlVzuteXCjHdTla0fuFOa/Ic439Z
         CFgVKsXS81F+L3IUwWhrDq8HnyDzauCJdIfhshdlf+cFUyV15DHZI5y9ZYoxzSHhSKfm
         +GIHAD4smCyvwNASRQ05jpdHFAqQf0v8D9r/uVWaviQaiZixyFpXYL8FBMmy6p4Ef5Df
         TVGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261016; x=1797865816;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=Em/n6eUJ2/IGLlt0u9u5t1X9sLdtdOR9+amBWAoO0TVyEgH8q6IjW0QG5VfohKPhD/
         +4dTlKCLN1ww2sr5UdFHcaCLlVNg8wOJEzq2GSx3nA8QgE0azc3pEKVU48ePXmYvI/s1
         +s5GleoZKNNPxCp7EpJzpz4sI3ALt9QsZcV2nEmiHfOn0cwc64iRXB0OTaBnyz/iwVMw
         qqasfS7ccoQfvHC3aV89pWireIgqEWIzpCcSgFyKnMaP2RccJxp1Td0FL7/Va142t087
         Kez45XBfURZEE/IaxwwajB1wWQRWvTDyJv0KVektZJSRc0vyHGmVA8VDP9GYN1jyVJvu
         7ZDw==
X-Forwarded-Encrypted: i=1; AL+hErEDgM47XBi2c/g58u9w4CEUoVyG9yX+sFiheTVPxKRTl/1VKhgV2eSeBMQW+VPm2lp+5YLUdlrwS4mOJyHO@vger.kernel.org
X-Gm-Message-State: AB4q+uGlC+OzKMX20JkHX4ywrRuBvE39JYBH1VatOqrroX4oRoNOoo24
	Mwa6Bvowvlw43o0KIcBcb0YC6dKaDTDNtWek3H/YEObFIBgXluiS490whg6JuGo9pddnfQDw9WO
	WPFj24SRoclpoeeGpkYCwxgYtQ1SF/Hor4qqMEQeRuStNY3/BPtRu6HsaJ3aXz1STZSMG
X-Gm-Gg: AZFdTZdvxTKj5yufWpmlznLPYsi1s7/ycEsNjUS8UVSU6+06BfRSQ8GGfTQkXkTtUM5
	BLnoc+8NgDzN49PTU4mOywvp7rWmzV8yFtj3OqUEzWFVUzAwnvhcDBf5aZ/yQhAl+Gk3pEp64i8
	0qJ102YvztfpSClI8FfXJRtpaJKn41AzEis4fyU4YcFRS4hi5QdlmMA75arbQycxVuVL/imesL8
	WJjPmixIVW0aKc+2K9mJu6m+smf5e41eeXFlEr46T/kYFmB7mfHpCbMcf7C1TVBbS3RQqf3uvQu
	AKFbjqNAzU0piRF34mDKLARjmu/SKysa9qybhgrmPDgYrtzILlYqx8MHf8VkE5H9sHuHbBkl8zL
	hxcUgBDDQbcC6pxjeKYTAayLJSyMyWGxvrok2lyWDcHUz+y8EJn9elqhbZ586Ke/3v9VOnje7J3
	k/l6BP64ooVhZQvSfegHxSRc6wWvUVcZ3rxLGYCMG52la6
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814385eec.17.1797261016267;
        Mon, 14 Dec 2026 07:10:16 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814363eec.17.1797261015592;
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm26090868eec.9.2026.12.14.07.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Message-ID: <16e8c6b4-d9db-4a0e-8d18-72f7d3a4694b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:10:12 -0800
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
Subject: Re: (subset) [PATCH v4 0/9] Migrate PAS clients to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Bjorn Andersson <andersson@kernel.org>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <179717849287.1234987.9934051881040464121.b4-ty@b4>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179717849287.1234987.9934051881040464121.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXziClSaqBTF6K
 xfInddp5DOPNFXlxTIxRFcAu2+0Lar9PGArdM31Sq7wQdufGonhWdVIq66e0Aeco1gHBT195T8A
 FAjxdlCfj4nXvAEQDfpqqu2eLt1vtkDxPM9T7T539NQGmbOg8h4/ZMI4s3XDkmUY9WgHpjM8s5C
 sg+c6MhUI2mN3r/HK4Qar5yDZGINBk4pKThLYBbzuiodyNOt6m5OADyrVugVXxMf2KpZv4aS/Io
 nIAqJ957n7wgBN98yKEY/zABUVMQa47Op6AwIWiSmDg5p4RJN8fs2TQJyeQpiNRr0C7D5OUvGsb
 dZD7ga0eYPkazik+hkr86gth4ujHBIdfm9yejVJfRpoqLZCTWeTTSy1TLa6g+HgnvZmf+iesEtG
 83tCO8J+eouLwLQKwLh8Ok6B+yvMzj4tLInZASo05VNSGRvvv3yuiZIpIxJuthvi/StYgpHVVKg
 HVsXQEd+DbLT0Zy4HrA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2006d9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=mKAEt_WvBhxFOPF00ysA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 80NWOUV2XAzlVk4KdcZE2lGmtXZbomTs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2rH2WZIXUs57
 BGIspjlfW++enPu6DHaNzoe/ZMA9XT9CJoikQAbClSgExrYpNDi+pxYCyXE95l6fqnDw3nAktXL
 QvoPDaZxsQ2iMwRxwic3q41K+tMWNvM=
X-Proofpoint-GUID: 80NWOUV2XAzlVk4KdcZE2lGmtXZbomTs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On 12/13/2026 8:14 AM, Bjorn Andersson wrote:
> 
> On Thu, 10 Dec 2026 00:54:42 +0530, Mukesh Ojha wrote:
>> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
>> public function, migrate every user to the new PAS context-aware API
>> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
>>
>> This series migrates every remaining caller of the deprecated APIs
>> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
>> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
>       commit: ca0bc77b0b8a8d9714a42c1fb2596ab90392ee76
The cover letter says:
Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Will you be taking the rest at some point, or do you expect them to go through
the individual maintainer trees? (I've acked the ath12k change).

/jeff
