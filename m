Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323864;
	b=qz3oUbADdw8UlYsF3SsFnag43RpSAT07ssR+BBRXNrROWLCgDlotLND2mNf1T1j8I3lk
	 QB2IxoFuwVmfvekVEF/5+y5OeyzNBXP0A2pBW89AFnJWjXtRb3JtfAqSa9aaQZAh397Dz
	 OXqRfs20RdNopTKfYKrugs516i7jEbLtktHUTIl5+ovIlIl0XZ6BdHKvGRSEoCtyzPgpi
	 3CKN6KdgcvEuPTC6yN5rMdYcxXpQLmBgTPmpj8Y+/x3DgeXrTtpocNlaDtHsC6Bj7rxv0
	 JdLwgXyfEN7PrPUsQIC3xfBtJ0e1Xw5pf1iMJph0qXcRuy7HEcr32V6CNdcEKXkjPUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
	b=nX+FON0n6FQAoxln5Js+lcwK7rsEdw05NwS0wFiF4YzkwDQkiYKsAZkoJB6bUg8z1S2l
	 0nNG3M5WIhhJlfaJaYARNzzVVIwchBixM2+5DmnM64PQGz746H1NjVuOtH1k7qKkUaCEk
	 mtyNMSFSmFIF2aVr31bFucq6fa+suxL56UevYo9fInECLZpdhFtWZXNJ9Fy9+YiZEC/Y6
	 rpR6QGlRkZzQ7U263j6VP+WpC2ky0R7prWRfTYPcgQLbAuL+POA+C5H8oDUxAG+qEz76F
	 E7G4HBVwZ5J02WNklCY5jQUYnEPPuLa+gLc3Rq896g3xTTIO/ntwIzlZAx872mBYisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Vx/LBTRt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JhEgA3m/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29081606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29081606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx/LBTRt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhEgA3m/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U1AG2433713
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=; b=Vx/LBTRt406gHySl
	RzFhedacpnr7Q6QL6k5L0UhnLjGgMeyHDHbfTsJKo/MxTC3pDCKlLGLdP19P6WeL
	P2P5x/po6eri7zQP8Sg4GEInLANZkaexejzRAV9FDPCC7930oktoObOaTig3gtNb
	d3ihKMTB1FPdXPDgi+1sI4I3uwQGHGOlsOxgMsyFI4qzChThX4jUDFYRld+Xqidv
	q8evat4cQT+XwnznpwHbwQ5T/fx1X/aMtsLjPzmiQ7YmMS22td83NS+JihS8670x
	aZS1lKvayW9Lc/aCCMZFvFptDWk+d3ySIC0VEpRj3EYpqUC+1dsHO46QOnFBASYR
	HlKIuA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e08y1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:37:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f803d850aso8208821cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323862; x=1797928662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
        b=JhEgA3m/T0yDpq8Ec8YyWPyIpSSb8Q2hl7a0P/tJoqaRN1mVUYKUWD0Jd5H/M/Pvy8
         aTzg3N387Gx5l312UO4g1rsPSIENuFqNrBKZW1BKa9Bj2efceSDYbTzLreqqYlP1+xHZ
         CxEGi17A689wfyncxrzgBYQM8z6ZaE90vKExTroIUjZML/FQ18T1pYDnzlnyGRyUGoj1
         zuURFPYKypMMoRoqo6gwEEIe+ipmT7qRrtfPz1PgQ8/h81ZN4qOR18+UyA/Fu1TT8c1o
         CexpADvq1tQwaBLdXUzpMW+jA/TyU7VC3yS/+M0bFmRTncxSVFVsWyXByUiWCzJ8u6Lk
         ws1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323862; x=1797928662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
        b=MYJpbr2aMTl5zpeRRdpDK+c+9Appb7ugk65vxQ8R3WUEApFNFuWOMgyzF2fzRTW21h
         HO28CMWFuQlMbOyqcVkOHJ2p9GlF1zRxwBs7YjkgkPXoM9Bdn7b9siEpwqV2lrevBKgs
         VGJrOPymOeR3z6SGhHXrirrTKnQoHjMudxx1kR/0Z6VlpEHZPFB2XgQ/j40AmvlGr3dl
         YCyovMmcMcyq6Whzptvn+SdhYrKkCC7lGVHsFKC4xGi6vy38vu9Z40JLLCQ9g3jO1Fmr
         Jjj8YroRIzzBztrgOgOeZQopA2pkQZXu9HxK0KuLTLy2BZmdba9Bd8jnL9+4BzwYwcb4
         NiQQ==
X-Forwarded-Encrypted: i=1; AL+hErFWxgZn16J0NDEteJp48z2THFl18v5HzTOUGGj9S5K8AIy5OjwStNn6o7qfvSDlz9dVPCzfF2HE/7X0+Hmn@vger.kernel.org
X-Gm-Message-State: APuU4Z9iREQQuAb1iKuNljy2iaINL/mBV3vP956gmFTY8zBLt7bod9MY
	BH+AfUHfiXQe9V29vkAWNpJxO++uJ5+jhRJTmY+Ep/TAX6VKs3H1b9oiV/i9NI1Aj0MOVgIfR1u
	oFhOlSdYvrbmvoClPp3x6iI73EIYQttkR1cmenZQHSWpcL0RtWBcflFPLGKKoazDWLAoa
X-Gm-Gg: AZFdTZdQ/4Qhlua7WUCWmBEaUEMblBaifaDrimzWTBReewV7WlKum5ApXtWk6apc7Sa
	auQGScCVLquSHEVUKaa9Rxx9lK26zxLbYFPKp/4SNrnObbjigAD3iZ6IRi4xsu3gRd+QlpNYIwd
	xEurYImEEPmxYHkA+MAw8ePtEqWQN6N1jz6DODV3U049uJ4eOqGhGFZO8sYLLsfPGvrnUijcXrR
	b3lGJeF1jmSvxsCf8vLhNA88bUkaF9j/iyPSoGBKE2iBA23+FYsWh0wwbig7NM3SqBY/qz3x8i1
	Yb04r/2zKgPeVZ6utArZgJxOKxS4r5n160DgilN5vAlo2BVptx507LlPo/nQUuOR/waDBw+kDf7
	LwezfpKnipv2CnV2r+zraLajGTrm3UoEgk/Sxngd4BVODFzshMiK7oxDXZM6+nCNim8wdr1qP4M
	8qhqbGMQ4K7Iy13Q==
X-Received: by 2002:ac8:5a14:0:b0:55c:3b4b:45 with SMTP id d75a77b69052e-5602fdb7f9bmr30390111cf.24.1797323861876;
        Tue, 15 Dec 2026 00:37:41 -0800 (PST)
X-Received: by 2002:ac8:5a14:0:b0:55c:3b4b:45 with SMTP id d75a77b69052e-5602fdb7f9bmr30389801cf.24.1797323861444;
        Tue, 15 Dec 2026 00:37:41 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8794sm32047166b.19.2026.12.15.00.37.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:37:40 -0800 (PST)
Message-ID: <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:37:39 +0200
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
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
 <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
 <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX5LiAu368ui8V
 CxNQej2d+s+8OjtIpD/FvtFq4F84D1HOlHTNNpYNzu0KEA3aVohogA/V/1CdOeAHYUTk+1WlSmq
 dhSGu4IDdyMIPankungNLpIRiqJ8xJ8=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20fc57 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_micQMDAO-ZVZRlpQbYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: _ZtbON7nCoKBZesPfAk5EcINr13XMUsT
X-Proofpoint-GUID: _ZtbON7nCoKBZesPfAk5EcINr13XMUsT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX0Wraw4QLkyQy
 Jxk6g9EE1bSeVrxWY6a2RgttbpIIEMMbid3YkF5XvYG2KsnZL0GGja6DzsIqUJZUExePlEGUFJo
 I6Eztiy7Y8MrGuc/R/gYsIsRzHR/wKsMu8yTLobgG4WlLDiDCrK8UR9GScxi0t4yRnBYhr/SE//
 +9DWwM7C/+/O1xM1l4G9ToMXpxxzSt92mlh4hy8xLjp2YWpi6bLXTfjjpNqjOg/bHZ7t0lYORlN
 r10uifygpGit2qDBuDmLbyBbs6rYYNSKhzQLT4OQK/FCFrg2xmQKj2jOnxQX/0ShDMiGnCRwk/G
 gr061hCZEOeTpgA2QMNTvWnKkhvOQCCtdL+AVdTEcSr1YDp2l7bknS123X7ybvhkZ91NiF9npg2
 ALEj/6o9V2dCvn0aTqnIXvktvrB72uKLe1pMG46jNTsIGV8mab1I33mIBAmDLfPp0MgyCfNVUig
 2RuqEwrkqy3Y0sS6DDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

Hi Qianhui, Vijay,

On 12/15/2026 6:26 AM, Qianhui Xu wrote:
>> Does this cover multi RDI concurrency on one CSID, where the sensor
>> and CSIPHY are shared? Say VFE0 RDI0 is already streaming and enabling
>> VFE0 RDI1 then fails. Does the error path walks all the way back up, and
>> since the CSIPHY and sensor were marked enabled by RDI0's start,
>> will v4l2_subdev_disable_streams() call .s_stream(0) on them and
>> stop RDI0 as well?

Stream stream api support address this issue. And i think is proper way to
move forward. I plan to remove legacy support and enable stream api in
all the targets. Please check my patchseries, the v3 will be posted soon:

https://lore.kernel.org/all/20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com/

Concurrent streaming and routing on one CSID with multiple VC was tested and verified.

~Gjorgji

> 
> No, and the stop you describe does happen.  VFE lines are separate subdevs
> (camss-vfe.c) and CSID has one source pad per VFE line (camss-csid.h,
> camss.c), so the RDI1 pads are skipped as not enabled.  CSIPHY and the
> sensor have a single source pad each, already marked enabled by RDI0; the
> .s_stream() fallback stops the subdev when no other pad of it stays enabled
> (v4l2-subdev.c), so both get .s_stream(0) while RDI0's VFE line and CSID
> pad stay enabled.
> 
>> Also, Nit: other camss patches use the "media: qcom: camss:" prefix.
> 
> Both go into v3: the prefix, and an unwind that only disables the pads the
> failing start enabled.  Teardown of one RDI still stops the shared PHY and
> sensor, as the old .s_stream(0) loop did; I am not changing that here.
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me


