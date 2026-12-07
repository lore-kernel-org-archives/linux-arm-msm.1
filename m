Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676260;
	b=pnl//pqX2FnjSWe6kX2NCfSWePy1Z9KVVHa3QY1XeBXkYHvKHhPtG2RconGZel5T0doS
	 gGZCgjyQ/8YQnQMj2Nocf8juYQs9Q04yxyaIQR3vAB2qiDCcfuZRmKSbQQ1+86lMPpvFg
	 d+BdPrtkqAVaiPorb598DZspKCT94bCCFthyWA1A1WlQfXhxgwuvl+qY1+PHNFIXVZTg6
	 Zxh0YM1RZNwqNHWZrl4oCuwk3Sg38qdqLSX3Ud6bYHkk54MfrsQdeUzoQPDswL8yu1OJJ
	 vPTza1s4Wv7Y5REeOMoQbcC5SoPuHZ7SMC41oJmwg5B34bScF+7Bfi1ByRmNWew8OHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m9GExJE+NUsffVkpIWgBDvbEBNqTWrFJv/+d5r1sPAs=;
	b=vjn5mVIe32SQNQ2jgwVbtf2e7xAt+udAxchJ3CFkpfEGQ2g/pCOVyQ/iM3lhVw7XtA3m
	 3Fmh41nEdW4v1DKNmokLyZB0tf7xU72KhwPORY6Sq2XMjNvKXH6VDf06qaHj5ewSK+WUz
	 vnBTIeqhFo7GNo8nnrd3jg/2+dAiieJQi9igd0S4415t9LwiRem0M7VCsbGqFM9TnjkiT
	 Iz3mqDxHjbBY5V9Iyt6MDrNgTN2YujDUjSTx6C0FUcrAKG8p/7Auyd8c7vrhZhRvuEkcb
	 9C8wzSQYIuHb86C8LbdWKT9XXE38jAqGJ5isQEdCPJaqIRnm05mSp4m/qnTd8Bsq0Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6bHPxrF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R5Vd18w9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9795606A334
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 20:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9795606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6bHPxrF;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R5Vd18w9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVlk6077170
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 20:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=m9GExJE+NUsffVkpIWgBDvbE
	BNqTWrFJv/+d5r1sPAs=; b=Y6bHPxrF8sQvjXr8WXEw3y7OV1v/0udcw/rml2LZ
	4qo7rE1ADjoUBS2PbCEGupVL/gn2cpfOo7rPP9MuqhShUVpQ3yt46RApNHRL7Ygs
	45hNUu+WzEN/CU1fU8hVLxRC0aUixgoHAoh9Ww/oE47H8Ga0yJJBdU7GsTGDTkby
	c6ulpFvU6e4nMGQqHLNoo4qN0D4+H62PW/4GotLqFm1AukQQ5fbAo/6xY6lpevAZ
	5RP6nGC+XsvJCjfT1KUIYck4A1wWCygKRk6v+xdlEkRC8un/PG3N2zyKaU/P0qvv
	4TB8eYY6fRa/JSn+7itelsLDysNEdx3AGfPR7SqiAmeMnA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjkqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 20:44:18 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so12373276c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796676257; x=1797281057; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m9GExJE+NUsffVkpIWgBDvbEBNqTWrFJv/+d5r1sPAs=;
        b=R5Vd18w93MFNT5VPnpeZKURcBlzCSRiubx/AI9v63XcTFHB6lZjMOWDSjyVi5p2I1j
         cSIJCybX0ElUy3h+DtYxobWWgwZz5xnIq0ZT559/GMWG6T43IbBd1KARm+YgGippp+ly
         VgFZdoA/4RrGkrRfhGo0uZYrW7JaFRG70wggUJShq05NCsTwtQBHd66mD3PIntC9xc2x
         9xB6dxzUYKXZnS0dgup7FGOnvYf4SC7bAh+4w9W321GvrGUwr0FBF+Ili2gu/hHma+OA
         6GaVcERK1E8GVWKHMR4+rbenbeCrz3LQ2PLmNfNpORlnjEoefE15tRYU6NROJsbMVpWH
         1jxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676257; x=1797281057;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9GExJE+NUsffVkpIWgBDvbEBNqTWrFJv/+d5r1sPAs=;
        b=YTWYH/2ua60c/BS64bq2n5AhY0+LHVSorXNBg7Oirn6RC+d0K9KmKgbmVNlLehRmeO
         AZ51saLFLFAnSpBtx5PyTLYBTcjDOveT0O15iVkBHqTVRRr/uhkmYC+/QD+DHoO9/fSb
         6UqCE5sWWIimUfaHO+XJhZ84Ap69KkVaSBUB7DWqBT/EYqhwC1l2V/AjV0DvXsdroCMo
         zeSZQ6jS9UjNci0ynMxM4TRKLw1hg4GwAPniRWCiD5G70/niVY1tPBpIXaIXIxHg1qhh
         NUknnvExQuTz9MV+rbASRC2haVeJ/yhkRBE2pSBTtowQOheY1uo723hivvNG3ETHIRoI
         Qq9Q==
X-Forwarded-Encrypted: i=1; AL+hErGVPE16y9QuHXQnr8RozEfSQynTaeAiXSLu4wUSXDMFFo3yHIZeaAqKIeliRKaho/fPwJLGHkHRZmbsLpbp@vger.kernel.org
X-Gm-Message-State: APuU4Z8wmPSBfTPhP+t3TVyC9F5aBHBRtAIVEVhmxuot4HTF+xYLL5Jm
	t1MwMQpigHEpBVk9NeGhSAquVW1kSlpWO7y+qE0Hc0lsiy7PZd6x9wPqbAOQNbv5B93VXw0FlKz
	TomGE/YPDd5mAJNXbluyHY8OrrCkfbFOsTT8S9mVsN+OIaZVsiDmJRCBrDwaPz/a3EQyzm0PFee
	gj
X-Gm-Gg: AZFdTZfuDFFDsQMtRmAQcgZHIRClOdW/BnIX13wh+XrpZySl8Xb0QWExcdFrXx1kg/q
	icocofWzTM0wfRS8awReoMJr7DW11GMgmNPqRrCwIDBsxFr95HObwH++RgY58nimyBVlc1a6ta6
	fU1BWKt27YJUg1G0PQRE+5BLmzZEVGm+fz3x1rn8h23OsalLq+oJ4tPM2PF9yvuRlPUOjqmBNe+
	TU1M9wW8AJAiyQYRvCHB+5G6YsCmtmucFUF1epYwPUWr0MCYIseYYHMbabgCIoBkKIFNsi05Zz7
	WYz7yp06jJ4nXAHz2Uf+EtoWnkOcv+i8E8Qb++MaxvHmtLwU/hosCvtRTcxhAMoJFqigKJCj/EO
	FfzjQPe4KmPEG6S5pyTXxv40xKtfjT6+wMToc9l5tgmtYybpEICfzYTSop4Wl3EANqP3W8KhdRN
	JGQKtaTUkAOqU=
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr12307272c88.14.1796676257304;
        Mon, 07 Dec 2026 12:44:17 -0800 (PST)
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr12307211c88.14.1796676256675;
        Mon, 07 Dec 2026 12:44:16 -0800 (PST)
Received: from 20e739389ce0 (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3292292c88.5.2026.12.07.12.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:44:16 -0800 (PST)
Date: Mon, 7 Dec 2026 20:44:13 +0000
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
To: Christian Cortner <ccortner@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] phy: qcom: edp: update v8 power-on programming
 sequence
Message-ID: <axcanYAcgwA3f6qf@20e739389ce0>
References: <20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com>
 <20260622-glymur-edp-phy-v1-2-814b45089ac9@oss.qualcomm.com>
 <fc3d0dfc-20cb-4289-a0dd-67ace50d42d8@oss.qualcomm.com>
 <179346367993.44447.8683103034067826560.x2e-share-edp@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179346367993.44447.8683103034067826560.x2e-share-edp@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX92m7eXAgLH9D
 1ymecUpRT0yWSFuFPZgaN5vMkCbI/T6+A9rlY6LC17Nkk34ssgeRb2qwrE6CGvnCloqcKBCXqqC
 Di0zlrOyc8NrtRGCUxNlrc7ZbJstvnUA7IyKXCN8Oz1G7T+uxu9Ala3zyiQpH6LPnqCVoF+B46p
 MRioFWdCsMCgQQ8hJ6y+oB3Lzpo/GpJr8fbAQ1CU9ZHUS2udcYtLF2diDRFObJxmVDV4sXAwlUe
 pwbwT44/IYjOh+gN5EN3yL7llQ50TeV8oOC5+PUVxgQyMS8lrmQ26NQyWzKpqXauudOsTQaZU/9
 pf8EJ80XjsmobT17PatCqNqZZxZkgY53Uq8Ys6H4rSM2dzs181xkdsG11Z/+7URlCko1bB2gvFi
 a6VJ7YCPNXal4Wi8AyaSs/uY/AselLbmklZyha2eGqZV0OA+nxlNeSSaTv9pbNiwyDNa3ZADFEF
 HPQvbqAOPD6kiZhGTvQ==
X-Proofpoint-GUID: yhBqmRUWqX_rXqOTwSIBPBfEEOtocFQa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfXwBbX6H8DB8hI
 qgzTpWGuRePm+uNAndByyHt8oHVd4DGpE/HxdXiWCwTyusvNLLJNGueE0bhxcCV6oVpU+QMGa6H
 1MRQhlz3owYzwcA7FMzFMZk5EIuUY0M=
X-Proofpoint-ORIG-GUID: yhBqmRUWqX_rXqOTwSIBPBfEEOtocFQa
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b171aa2 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QnEvG_Hq32h-6YS2a7kA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070072

On Sat, Oct 31, 2026 at 11:24:31AM -0500, Christian Cortner wrote:
> Hi Konrad, Bjorn,
> 

Hi Christian,

> On the Asus Zenbook A16 (glymur, eDP at 5.4 Gbps), this series with
> Konrad's TXn_LDO_CONFIG value (0x91) fell back to 2 lanes on 14 of
> 120 link enables, with bit errors on lanes 1 and 3.
> 
> The firmware ends power-on with five registers set differently:
> 
>   DP_PHY_CFG_1             0x2f -> 0x0f  (the bit 5 Konrad flagged)

Yes, you're right. The documentation confirmed this as well.

>   DP_PHY_TX2_TX3_LANE_CTL  0x05 -> 0x00
>   TXn_RESET_TSYNC_EN       0x0a -> 0x03
>   DP_PHY_TSYNC_OVRD        0x3e -> 0x10
>   DP_PHY_CFG after DCC     0x09 -> 0x19

You're suggested values matches the initially written values, but both
documentation and Windows driver supports the values in the patch.

> 
> Writing the firmware values at the end of power-on, all 120 enables
> over two boots trained 4 lanes cleanly, and 10 of 10 resumes. Which
> register matters is not known. Happy to test a revision.
> 

I posted v2 at [1], with the four latter registers unchanged. There are
a few other changes that would affect the link stability (in particular
the voltage swing settings).

I appreciate your validation and suggestions, this is quite valuable.
If the issues persist in v2, I'll revisit those settings! Please let me
know.

[1] https://lore.kernel.org/linux-arm-msm/20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com/

Thanks,
Bjorn

> Christian
