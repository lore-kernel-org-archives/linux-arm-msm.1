Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092046;
	b=PZDcatwFclMABKZhLVyxDA/lKgPOe9oH0CtRp8nlI7NRQB7VowPf/KiNvBUDAlJ0dnGE
	 DOrGmjcpKG4/nBCYjDX7fZL/WOI+KV1QmT0TroaGeyy7HtGg7L+cE+SGdOXchQrGNF+b1
	 Bv3p8aIiyY7m1PbRDq4BlmOlrR5GMq/WSZIwwiL74CCgkMIaZe9HEggr6JpAtLVoz98rh
	 9sfqj3rZKYkFmC+39X7GJhu+T66EceJeXD2g5ugCzH0D32ErZRqCDQPoEwesMq8ftynxg
	 8BPJeqm7/ImPHhInUUavN33WRDuKES7DlaqLuWV41AjRAM3gw6s2kgGPKiEplfXU86Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
	b=aSN9gjmmM+tjj4PnEfhrkfU3iVkd6R0caT0D5Uslh7iP6WX3/Dx78//oYv1ttLS4+6dA
	 +7YWy43AWYhUlOeftIrs+4F2bJpdWgGkbQPcKM82VVs1of4QmRRrEBV0obJEPZgP5hTSU
	 4Ml5b0h3qNMs4jcd3uDvqtRcBEDLcE1pK7ySoCyT52CfwT5gFuLGBZeDADWm4C2A2B4QL
	 JWy7FUIJm8LRzO5XgxAjTIzpHOGKxsSruCzrLZ1Dq17hSRlr/mGa+BiuFhf6oIMIjX0Ee
	 yh3pO6RzheEGI3XTdN9mTP9s4eDyFr3/sQIyzyGU5LFacR7ecQA3M9Q8y+14gAlR8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO5f0Bds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmIravm3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05442606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 02:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05442606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO5f0Bds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmIravm3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LQCF399595
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 02:27:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=; b=hO5f0Bdsl2V2NnQ7
	WGC+75cOFOKrZ8UGqcfbA8bWiy2Ev1uqVmeaj+SiE/s29x91Dkm/TLt4DLXh7LnE
	xTb3j+AeG/1s4JDBhgWknbBJyxABiOC5l6aaU3pX3sC9F6x6yymkAyUqlVGE8h4Q
	uY1QfvDcLKo+6Z0k+yubhaHMLUh+Q7u8h5Nxe6FE0qVdaBJjX9in3/lZHB0ehRYO
	05as7iRRh++9ZZgCztKeU6uyTv5wXrKRNdeHmDThkSNge0fYzzr3Kwbctgpnr7FJ
	TWTyLnmxcpZxMCRCMHVIrMuOOG8NBrPQ72mAaCkakylbpmvp33KUBqKehJjPtZ0M
	MlBdiA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0usjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:27:24 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b588e4bd7fso6756142c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796092044; x=1796696844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
        b=hmIravm3KmmYa76hEniUvuQyG7EmrOh/K2ObVPnelgySlfybDxSFxkN1rFuR3uOBAk
         s+Lyyy9KxmUyIPow6wbosn4wlH0+Z3U5eJRuYhunenrLhQzV7kAAR3LKjG6potQapq2v
         IZzt5+cei9m2OfjCImCh1ifvyLrDBrWFMLBom2FFQ60RgjSx/Ldn6rOlbXc7LmCBLBBp
         ICoPdy4O2pCRKhMk85xKoLT9z/oq3YCqW3wrIIw4peajUb6LrsHpxP876tlj1eAa44QB
         9OSAKugm8g2FZtobbUQ0RdT/ZSQBgpdbxHUvEu4Hd0OfR95Itztm0ZmFuo/Ux/VoL8fP
         4x8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092044; x=1796696844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
        b=GTnJhQp6EllCIV9TkskUwCipuEFpOh1f/pTIa9UlVH1cASoE8+1dekHrabYBainC7z
         5YR1U7ZuzZdxTsUwBm90p78GvyLA8WW+gIxxb+me2arpuTrZgPM7vWDaIacOxLpF51Vi
         4FthAiVDRWEJ6zDRHPcoGTGmmSmFFP63nTkcs4/Qs0Q7HKRkzPJ6HtL7HgwWorNb4C9b
         E8p0ON0kCF8Jnj+F6s2O5WVpB8NxPoErjgfc4Xpo1vQ5GfWk/BEK8uqcClmnFPtv7D9D
         9/GuG91m6P5CANldtdFmOQKoRGqjkCDawk0x8uvoEJz8/heXoF8Xotgu4l3DA0xxaK3s
         nY9Q==
X-Forwarded-Encrypted: i=1; AL+hErE9BcNW/teb84mJj4wc0zmgMIjvrG90+ioWWaGnu6dQV+TbEeKe41KCCuDQ39P8Z7HS7LTeyV0HxYm9C/Er@vger.kernel.org
X-Gm-Message-State: APuU4Z/nVjXGEkgblD5Inz+6brKt3nsMjPN5fXl5Kz5gTis4dsCzBnIj
	jW5N6BOo4Q3B3EW5ENNWEX1F6aNjftfE+tLZ43rKen5S3n1kBpcGragQtKCfjTAdrnI/NmcPfjt
	zxUcqPxBXqjS9brNSYLklPcX2rxF3EyWpt+wO7K7/u0siyHeZdfpQGnJ+Zy9EOgMo4Oni
X-Gm-Gg: AZFdTZdCgYkv42kmkAF9WXLORDhxQf9SqxGEyaeWbVLaQHFuMILtD5DI0FnupVPyDta
	LG7v/XPpeR4jXI+8jBuSL/XkVikcCMjbcBVRxsQCaLCvOBH0/Rq8ep3rDz3FAJezGgzG+6qI4Nj
	yDo0ts4M9dc4nG0hbQGjV6WoyAG0n2wNTvhxCB+s1y5S5H80n0D9GseK9TSod9dlFLip14zxcmo
	75RULOXVh121EvYnyPdD9r2Ri0GBmn2JPV14I8MmEFhmCHhO2V025ZI+Ig3HhgHkl/wIaxJJmgu
	JXa393TWw2hN95rGAuwiHXt7iHF+VWS/RAQa02Q74z5LcIIIlz5ZALVXHg3uqIpYC/7UNVu7lSO
	rYYvnY8lKQ11sOp43mVBt8dKjG/RkcxoiC6u2jxHywfCGNzh4pYoqbu7aMfq0Ghni6KNcrHDXuj
	onIzzZjORN/ddjJ3TtU5IW48E=
X-Received: by 2002:a05:7022:1585:b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b55690c5a4mr35982886c88.28.1796092043746;
        Mon, 30 Nov 2026 18:27:23 -0800 (PST)
X-Received: by 2002:a05:7022:1585:b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b55690c5a4mr35982860c88.28.1796092043181;
        Mon, 30 Nov 2026 18:27:23 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm100005774c88.5.2026.11.30.18.27.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:27:22 -0800 (PST)
Message-ID: <7a87f13c-784f-4850-8409-1c3bd6718d9d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:27:22 -0700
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
Subject: Re: [PATCH v3] bus: mhi: host: pci_generic: Add MBIM-mode config for
 generic SDX65
To: jimmie.lin@gmail.com, Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, daleyo@gmail.com,
        Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
References: <20261120-mhi-sdx65-mbim-rfc-v3-1-20741d24da0c@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261120-mhi-sdx65-mbim-rfc-v3-1-20741d24da0c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pivGf90r6QS6NJxDVR2jcO1RB4nkPC-p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX8LKgPQAMOFi7
 w/QQ4oydFjZgyXx+GJ7WBSUbLM/RnfiEv/JXt5Mf1h6Qz7s3Hg8y8O215hSrSUurAONiWSnTw9a
 n4kuaMHHPW/RYt0fw2tpAYDrwfQ5M6M=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e308c cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=y2ZT3rVQtDScxoNAE1MA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfXx716+ekvecUF
 Bhwg7iCcnFW9Hu9D0X2Ug4MHhr1bgv3xrMPeEXfTcMvbtyrMi6TNAyUTXETnJe1Yf7O73v9f6ix
 QEFCGP4iFsBwYmpKvbe160/BbLdfilMBimU3bdD3Z4nRvT1p6bUTN0un2pPy5f8lVoxS/LmLuim
 CAbuzkQLSvX6C/lwWPSotzqPuUCcartvrONEYeExzoOamjRBBF+1pv8FA/Glv+KSYHZevyemP5p
 0iyIXTz3hdIfcG5f36AwMD4d1snQ5UQr/TAnwFE9Xd3eIneHtSfZEuQM+vgDu+41ONoTtXO3aAK
 nczigX5V0YVBoQTnncdBeNDX2626EVr/fT47Bp7zrUOMCuKz8CwP0wvncwKatVuUqP9VWonVx01
 Ao2PPKM47UWfitNen03xxzB7s4kIS9+LcVB6w/4lU1agOESm7mBf2XliHMBf4od+yqVER/wOdb+
 NRHkIec6aXT3T+O22hw==
X-Proofpoint-ORIG-GUID: pivGf90r6QS6NJxDVR2jcO1RB4nkPC-p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010009

On 11/20/2026 9:30 PM, Haipeng Lin via B4 Relay wrote:
> From: Haipeng Lin <jimmie.lin@gmail.com>
> 
> The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
> generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
> firmware it ships with for Windows.
> 
> Control is MBIM only (the QMI channel never answers), and data on
> channels 100/101 is framed as MBIM NTBs: the modem reports a WDA data
> format of raw IP with MBIM aggregation, up to 32 KiB downlink.
> 
> The generic qcom-sdx65m entry names channels 100/101 "IP_HW0", which
> binds mhi_net. mhi_net expects raw IP, so no data session can work.
> The MBIM-mode modules in this driver name them "IP_HW0_MBIM" instead
> which binds mhi_wwan_mbim.
> 
> Boards with a Qualcomm-ID modem in MBIM mode have so far been told
> apart by subsystem ID, like the SC8280XP CRD's SDX55 (17cb:010c).
> This modem carries the generic subsystem ID, so select an MBIM
> configuration by machine compatible instead.
> 
> There is no known way to query the modem for MIBM mode before the
> channels are set up. As a limitation, a separate SDX65 using generic
> IDs on a matching machine (e.g., via USB4 PCIe tunneling) would also
> get the MBIM config.
> 
> Like the SC8280XP CRD entry, reuse the Foxconn SDX55 channel config
> which works with this firmware. The MRU is 32 KiB to match the
> modem's downlink aggregation size.
> 
> Tested on a Surface Pro 11 5G (Surface_Pro_with_5G_11th_Edition_2077,
> modem firmware 251216-DE-dc49bb9-00197) on a v7.2.11-based kernel:
> ModemManager registers the modem on wwan0mbim0, uses wwan0 for data and
> wwan0at0 for AT commands, and connects over LTE and 5G NR.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
