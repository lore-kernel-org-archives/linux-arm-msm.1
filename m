Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842161;
	b=iN8/htLSitX+Wvn0j7nqrzazhI6UiAb1QQQ6l8hD61AWSqKIQ32LekzLE2ZJUnxjSEyq
	 ujbGRzURjClK+Uu3gFUEd6FPHqnYBPesPUKkynR5EWLIVvFBmC35njoZqRNq90SN97Bq6
	 5vWmz8ljCyxDoF2LM5tZu2wI67jaPE6OFrnek1OYAkX21127LP08gNhjPpHTT749U5MVb
	 Go56zGzF6O1RuojX8rzb48Z9vtnqRqoAacKeGu2TugoMksfpxgEle1zynZ4DIIrw/0nIf
	 osbBFkuvuxJGhWMIdPPwYHH3ezvtQ4WopgooroTGSfR2023igBYribRl9pc9cvqc1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
	b=uwcPY+dco619SYpXCQxV+v4tG8oZslRjl9JLeEy+fCgG3cnez6oAx63SxcfongOckaAG
	 6H/n9dygWFSH8et14pFk3BZLyDL6T8lLCpEa7tG6MHMphbY3h/3CzIvCK/t41atir3p89
	 /gD4F4uirNZR110Sa9nXj4j/nq06GbwevyGVtr1zzFSjRwBeeaTvTNsqj9gBEA8oOrSfy
	 YzuTAYIBBoh1VJtUrzP2V8VCHmuLND6ek3NBqCTM2tFBZkJTN50fsmviEUykySX/fmgot
	 ELkVmkx4GHGGjs3y0iu1bV1/fpiiCkae5WFSz384TrQPzm16vuh6dymLlbxdunI6IKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MecbG3T3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsfC9RUF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AF7606A68A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AF7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MecbG3T3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsfC9RUF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pQ4v4038401
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J6U52V7A+kFKWtxg1yqaN4Dm
	ZPFCSgk5ZcWR2cp3b/k=; b=MecbG3T3p9hLVw7/jOelhSI0Hs6kx04whgJROyET
	jvZh3LavrKRD1r7KRHwr22U8YRpaRuGUAK2pPsoXQtDe13zniMtckP13zsMy1vUm
	tGyoos/VhopB3H2tTPDfXZGp4mzvu+PeKsvMKBwZ4beb+oXM8vwGY6sziggQL59b
	rRXl7XESw16htSzE7rDsAg+SvLGb6pDG+vbQsTfsnMRqHGfJrqdLxC/vlKwcKeZW
	wMkqGE+6qsF/NmRw2i4tWqrIlsM+vC0UeOoVOj5xf6PeQikAqFygBe+tn7H1RvUH
	5kvakZDYPdbVR5DoTHyx96pTIIp8DFKI6B4Yh3kM6mc9jA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k58kd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:36:00 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso3291542a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842160; x=1798446960; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
        b=JsfC9RUF/UkSMwzEg5a4qfcv7hkNZqTrbAhYRnrk4S5f6QLDQEJI0iJh0z76FWl77X
         oa5d/4jSX8oCB4mwpd5gaEHpzjmS/5zLMTdcznPGZEcpQyMzgmJKdAg60jnvV7qbVfA2
         nPKPcx0WfhIqlIv9XK+mJOEFJs85L+uyDVhlxGqSoUHq1ID0AT03hqwxQzKCiTwMvbnl
         ZV+6qvQLVAXVKtPjw995tkCV4IFm2xeFqw5I/I97eW21KZNbsRFjQlW8UZGSiVNWURJ1
         eXviHPHxWIy+U92nQ3QYeL8xlmqqPvNNT+qofJLMKA/x5OENQofjsu2FUg8xf1vGQpTB
         7uVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842160; x=1798446960;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
        b=RE0neeqj24VjqWY9q4SpLhhQ8WE8j8QRwSl4KzGRUxt+T9S/mZ+u0CM30cXwI8zQcc
         XUNxyVMR1BHzbCIu/cOSX55OawKz1h78pubaU+TOp4hSMpU9B6ybfgCAr5XujYvMfRxr
         A4TdjsZNE1Gbnjy92f6dTpvc8k4RRPC/JBzmJ2JthLz/eUt+BAZ+C7HplrWhEnXv9387
         qxmy3wIogaLv1UhbDQALmPywJGYI+KCoeFizRbUBkqhnaRPpI0eDbzSrqnCEoF6EviaO
         YLoW/ONpg7uZcTIJTNpAoM/47+v5arjZTEgSOxwEduqJG2VB9USMBQdIZau4tMvWUC/r
         BKJQ==
X-Forwarded-Encrypted: i=1; AL+hErH0wIJAyI5LjMUksYVUggCJdoLZ+EqoBpoTxUj816Hx1EiAi6UqLYl0nUaWz5XGfNneFzGKpRZ/mYhvWauT@vger.kernel.org
X-Gm-Message-State: AB4q+uGqKzZGv/dFU6Rbs4zVLEGt7FCI/x0cS+/7DuuG8pUSPsCfMwL2
	ak6LPUwKD9PHLJPYNJSFiBlGrjFRUXeu7nEPZhO0PCu3B7VfT9ridHWLmaO55dubHS66WJPGQX3
	vx4LgkCg6RXpAj2QOBYMuV1XkBVCUdJ4jXYz+q1sLl89/a8ZEV6BFGcycPmqLJ/Ig4gRf
X-Gm-Gg: AZFdTZe4Rqv9xfn5iCcj5ww45/ISzKaEhZneKtwi49H5u8Iy3NnIRw9hWIKBinrxW7e
	j+JkFbWqINb88xPvqbRo+RWirOdjvGKZxi8U0MbpYC3M7fr+mif7yBkVc+cPkWfvkqak+DAuHt+
	lIVnJIj7D69WqZH6SjUxUkvrIODLL3WyEOZea/k8MlXxkOUaEEe2cUPkGeylf0cJxTiC4QeUL5N
	sI16NUEjNl4o3BuPkF1wVzHGbubeNv1CJv5QFL0/TtRMHkuLUGBF5tFITd0OBlsFP9/azNY6Ji2
	9QE53bwkarKrTPiXC0sCyYx1Jbzemx4NuYuMmocml0470YJNXU2HzISAKEIV+Aw9xvaOpoTsUhq
	xP/a15NZ/b7H5jEkU3sRWPSSO/b5qNfZR0krULPe7/KYEyldLo6AYFpWvgF2QjtxGyXb+b2M3hd
	1pca0K2tOHvgpcETPpxb4UQXFrrw==
X-Received: by 2002:a17:90b:3e81:b0:3b9:b778:1907 with SMTP id 98e67ed59e1d1-3b9b7781974mr4341432a91.51.1797842159983;
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b9:b778:1907 with SMTP id 98e67ed59e1d1-3b9b7781974mr4341409a91.51.1797842159520;
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910d581sm9772324a91.0.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
Date: Mon, 21 Dec 2026 16:35:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: Add device tree for Lemans
 GearVM variant
Message-ID: <ayjk6Pfu4cbMIxXI@QCOM-aGQu4IUr3Y>
References: <20261031131042.1200862-1-shengchao.guo@oss.qualcomm.com>
 <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
 <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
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
In-Reply-To: <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX+jxDXKSZ0C7R
 s8hKZ2i1c3cPd25eYpOcLwZWj59NmXYxaXryBgj/jUdJacuajGDdvoBUAtRPlesQYmASHjbp81Q
 cvTpRB8md8o7RLVrPzmYeyCVKXp24O8=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28e4f0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UGcRCnuf99ber1CEACMA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: YvvyzacYx4fHUEdTCT39FcFcPLlvaMfJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX8KvAXtGonk5E
 F/qwJTqx8+PgeMyXg0LoTVbVrr86ZTG9sGob71FWGvGKcBgfIACzGFtf+Cx99qsUO6VLuUayOgt
 Xl33TVHfRTQ1g9shYupWApWKCjO6f6VkpQ11tYTOQvl/CCalNcmW3pfkt+oCdd2fXUM2ZbJO0to
 Zs42MWxSXZvDDI0fly8HtIHhlgXvh1FWpgc1miklfHRj95xnZITpsoufOU7xOOwvJ3NOqfi/SwI
 ZzeLmsUzPpBbH3a0ODsXGz6tuIO9QpfRMCE2j0lzmRdmWjwUStUngWX+x5wCsHI4QZGXw6tcF0+
 I+QH65m7u4EOE5z07GfrSTnUQjqutd+/HsyNZZ47pVYpPoD7f69yFEkDPIbugD8h6M5/kjc6rjK
 J5kBF8Bs5sg4YZiV+u8zVKTr9VBqtrE1RhU8M3dWJr35WmIuL+IcgbNwmQRaOWaDQ/F+jnvEHTX
 hJDMfo49FRrx/8o1Uww==
X-Proofpoint-GUID: YvvyzacYx4fHUEdTCT39FcFcPLlvaMfJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

On Tue, Dec 01, 2026 at 11:28:34AM +0100, Konrad Dybcio wrote:
> On 10/31/26 2:10 PM, Shawn Guo wrote:
> > Add lemans-gearvm.dtsi for Lemans GearVM variant (SA8255P) that utilizes
> > firmware to configure platform resources such as clocks, interconnects
> > and TLMM.  The exception is the TLMM GPIOs that are directly controlled
> > by the kernel, e.g. PCIe EP PERST# and WAKE#.
> 
> Sashiko has some valid comments 

Sorry for the late response!

It's indeed a valid comment, which I overlooked. Thanks for flagging it.
A fix [1] is sent out.

Shawn

[1] https://lore.kernel.org/all/20261221082918.620548-1-shengchao.guo@oss.qualcomm.com/
