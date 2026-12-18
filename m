Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=KfTywg3IITdFpLI39TNgqlbH2jOGr2lfoI4Smy6UFhATSfqOpZ3LyYwn6HEYj5Oq6uFa
	 WXd0R3ETzBGRswbi06bnwsHkVcHwwWTK53uQp4/w//UIlxDO5TCLQ8l+UzaC76iE9arFR
	 kibGe1ePdWX6U5x3RwlkKzwj+ec46fa3n8GBhHyVC/KXpu/Sao1b+3rrcDlLCTleHp8nC
	 fSQNfeaMzNWWD3eLHfxxanJDbRTlO8wZ/Mvu2fAeg0f94KKAPQJ+X51UxLtkTXMcMwMXC
	 CnvUyUB3lbFZU/K5GFIwdzOB5ZlZDOZ8ZaBclKIDWzI/O3jKG6wU1ViH1qTn4PythEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=qHz6ddUXB/RlpxIhT750rBWX7RIzHElyQWnLMpJppasXLMoPqfpMMadcbOJzLNgNV3Rf
	 01uNlGpYWkdsPVVmgWm+7wq34o0IZsOqeyVp7CC9TEinT51LOYPVY1lCFeaTnWEGNY/Qv
	 Ficbeu0S4gqGtyCatjXrVFw6A71XbsAaxlhw+9CZwK5hYPJJ0QxqahfO/Oz2OJwU0GyUn
	 gO8awy1DGJZhHqH88UNE/quZyjlaTFb2HMs8DJ5b3e0rPRNi7wGAz7+StqxqYD0JLXIbY
	 aCMvNh72U75l0aR69zj+XiZ8ODSSqj9OR9l3+lYGlwwIQJG5ZTwN6pqgh/5mEWK7rdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7224E606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7224E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtvUc755499
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e154c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a489564e1so2300336eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=jSY4xt8KceJJOIBEWyn7/OccWX8km8f1MaPRRwNrmoJ1LLUofsM2CPtFPYa8eR12Db
         clVLfUaQmumsl2ig05nO4sQ8UwmC4ftetzB0nLmTmylpgOIFjiCoOHHvN4q+3zHX3EGd
         FFdoqKkp+Buqj7PDuAMVmpqBdfG20U9Su5JSXue0vFXAdk2yZ8iFGVevOTex8qUaFxY5
         yFIOvyBYjM5OPNC2y4LavOgr2VHRoD6L/UhjjFv8M3mqb3EeF8c/zfyJCYtOKNbEMiqd
         ZLMXveT37Q/A9ze4oDFY4PY0CDNdUmrEZ3eqLI8GZZb+V00Coi8EdBRTrM6wdEFyqEa5
         z2Gw==
X-Forwarded-Encrypted: i=1; AL+hErEkENsjppQqQhaGQas9quhtJlMs1/UIaNoE4lSJdaM9MXSbUAjRAVVuPcO5oUUNLyME3JXeehovHJDTPWOq@vger.kernel.org
X-Gm-Message-State: AB4q+uH5FqMbgBcjOSk3JgsA3U+HbUe6YVdt4FvNFBJz9B5J9FEd8G14
	cc1BVk/gbDQHa0Hb3lh4Y/lZ2+tHinBUXNPPYbRZ1jTT3sYRWXSmUOwa/qnQtTUtTJkxXmAcvvc
	itMF6pSncKsT2awFG1z6J5gB4KWm9WzOPzy1XdpnlZpMstBS6TWEjIipikckz4GOmTswr
X-Gm-Gg: AZFdTZfcvHKsHmoohDYXSLrms1yEh/Svp28YZkpwEKtqQ6OXAIQ9HrFb1Yspx3afele
	Ei/s+PaEJdsu3wnIErk3ze2nv/vK1rvqc75AZJGN6/TIjJ3wiDk551Jdxs+Qj0Zf+xjQQKMxsYT
	E3MthIRcx6UmFlfPYQUL1zeRKp3x9MwJ9eFwj8C0qT+1EI9YlQRJnD/uCIaRYmRKXRaQshSumDf
	ugXnlAEAI+Lrnx6cFeCW42LaQ/9Fs1f3oKEaz3xvNC8cIwqGcoahbhimx2VoHACVmgLFCJSjj2f
	N9d+MtusIb4UvHDD3qbS76jxmFCx1n61bJxMuGTj9G8IPK9J6yC8i4eVaf0BQzFuQHzoqM29/YG
	ld9sprMJE1RGE1Hn8R3wVaqyeKSFE7mAHpcFe3SK7he67YO/e73Qcynas4xRBCJQGbsXNX4ieu4
	4QFv6/Rj8ZR38poyq/tLrleOMtn9IbnDBsTQ==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010672eec.28.1797616175951;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b257230 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 0lyrooDXLX8wyvl2NC7rrZz6x0LcAPEO
X-Proofpoint-ORIG-GUID: 0lyrooDXLX8wyvl2NC7rrZz6x0LcAPEO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXxFhBPDCvxVbe
 OonNxMjXxA2hfH3SIesA6AspCqa2RWxZxM4qtohk+ca2g2/KE1qxkj16+DJVP1HiN17EHUWlEY2
 epphvhWZq5Gtx9kMS1EKgFmHXAR6j4jLi0Szlv/Ms71J9zaY+2Mz4CYZaVUPzP+FjT4LYm4qDlF
 cg6k21UZ9HWTXeW5NXzBMfKYPLJmCK8hooApZofoKYO0qtERnclRwoW3RIfD7jNWEry+cegbeD3
 u1TS/K+mdq6VOpEd1U5hd3QuKHswTQAFuYGwvZ8lxVilo+bMYl2oSaFtOPTekHceQBMQp5EWbIB
 fHy0S7Wq2cE+h4tXh0rUI1foCZh/nV3OXJY2e2P7xuTv8EUAsldgdN36dUwVSAFfL5Wj0KBNNKw
 4SUcbXWUvRKwODJV27uE7ikUXAL6d53oBkP61B72XOJKxh9+dGRDR+wuFH45PyRB7Exl3Zj9mOB
 REBK5oNKCOKJqMyzkzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX5bhNe8Z31mnn
 gfYBQr+H/wvZ8uTL2JEorcxPSB4schETWIIMHm1vOKW02hq1/ly1FO1ylLQGRfC1FcFbhlxu+yc
 U5FAC2HeXxQNoC92Av3ePwPpJsmuiUU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


