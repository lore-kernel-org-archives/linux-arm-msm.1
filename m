Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343024;
	b=BrsyZIZHrc2cCZY98DOEsq1SEYGsSIrCJXDndymBoX7mC76kHXCzWSweJb3AZXHURV/x
	 rTIYcGNd04AVibI5F4YsFza4Zbl4tB9LbgSj3555fKi1n4YrRRicUg0xHNy0F8ACN1DUR
	 3VI4Cel7u/WU7JCQwww8HGe4u5IlSreS5oSWI/ROFCu1YLEWbaYN/hudJhj/evefZvkFq
	 XlNG9Ft0DFFVhfxU14ePW7US2qM/3LRjqzgjNxqoOmRuOUL0TGEGvtkOJsKURdOk3p9A/
	 vyRBHRNWP1Xowf+DLnMVPIx+AJ/sc0TFT2Fcog27zcxAadMArF7y9DjkVgja0bdZJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
	b=pPGZ8dw+q4HagPACyP/n0UXSU8M49P7Bss/f1Iqe1TdqUhAyQ8xnD4CNGBT4aKFiofG9
	 NBVMWols+UfwL+MWd9RfSKS+1rW/sdxW3U0HpCKe/K+LJ6X7XKm5Ezr6WFMC0iWIghKcE
	 0+znYfLHTrmsvjQNCwarz2rhs+6NKwX+H9ohkbhPTRKxzRwXq5o3Yanl796GxjVuL/mGx
	 vvm1XSW2xLGx2qQzpB8zbp1/AKt+4OuVxyi8fKP6GsgfqQA4OMYG0u6jh2vItbr9aa0hW
	 ZcxKRZ0c0GVeESdpcQuJdSKQgJw520sKzTm5ZhV7NDuNO2w7GbqPgF8Ylj407szqgyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUYhqqxB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA93C606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA93C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUYhqqxB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27672573192
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=; b=JGiYAxeUSTcUD2Lz
	ep1kWjyn+0OWe9F09ZZCnynHdC3VwHSuWfcWgcI6+LdR1lXefFgBMdNRw32+/ks5
	ghqUCm5iirc8cI2AKFh6pBSDXH3kwJY4MJUCPg7M7uyTx72NWi8VSRwjT3Njrbo1
	IIvNt6HsOBToK+HpsPTEzwGNFC7VYlDo03z1YjPHjmhPPXnjs0L7u9G7OjOpu8Ip
	nhP34LW/Rm0pYHx1YoMEKLgHG6RFrNAKVvnKapnE1dyBcyM6AEkagHUsEUmswZZ3
	cduvQW9CDN2No/u07cJP1A+XGN+bzgeY/yRcOCv7U0DXCHKAzqJXdwcQBhQ7mPCk
	tOW7TA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy427v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1524671cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343022; x=1797947822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
        b=GUYhqqxB+TyUvBTqG9/RO4FfFhSjR2T9v3sjUye7fgfirqHGZTNGMaBIoeYYq0m8uh
         9n0q5RN+V2gkmAp36q8O6WmpRASrNKIbpYxtAyqhBU4gZFXRu+Kzw+sPy6D8DEei8xcB
         9BxgIbH2TApkwyKGe/BArojO+Hnq8+sGIWHiKvouJCfX61Mh5Cr4ELRhyBIxqJfmBg3/
         1rwJT73wYC9w47nnj1rDMamdLFH7rCr+8PZBR+3lowkZ56xaezGQgTnEbZrm8gOnLC2K
         T850xfavs4JuB+ogBRYpFzMZZYthAujl4lf3/4XsT5x6wIkglOZNRAx34L9vLOs9fU3v
         54Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343022; x=1797947822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
        b=kRqyzc9gvqscJRjLNlWdEpe8cu/+OvJTLL5KXaNPnMeFmcBGAq5MAJvpU+7ULk6l8C
         ikdgBzEIYSfPp2yllqI+C259AirIPBaK5RHsDxDMM2xzqxuqIiBNZZ4pkL5ADEC9xrJc
         efq29lQarILeetL/NudcRQfMPbeqczpioSbEHsm0wqqb29O9lLQ3GR5DikwN92HzJCUk
         gaLFOBT+Ld0NyZ6nKi1Jq8ymAu9jBGFKzYXUGzgUMzUSH57h9lQPpoUtz7PAaaQc3ZO3
         P7Bv8TxbEvY97XXP6gocMWAxZMA4Gu7Xsdanhmwptuw/XyndxwL/pWKwAw5C9S1Jxt20
         GOww==
X-Gm-Message-State: AB4q+uGypopMrh7ShQCTLQlBmBmV1hploNgd99hAbVbI5+tzvYILn7j3
	vI1Yd9sxxETTcKIQQSq9r9J6Q3Ot21Si2LzizEDbLsUq5ACmsOQqLY1FoMT1ByVFonNToLC35Sb
	XHPbC9eGLPsWA73fSAxhAcygPzj8oX7eMuey/G/bbV06K3EDrRQrJJTUZJ3jO83oKD+2Q
X-Gm-Gg: AZFdTZePBj+/VwQvEF9dSAyIuUeDrEu3MxxDMc2WH4dJz2A8ezQO/dVySu55r46ON9P
	iJmRX6BJ3tVB3tNYQFFDdRbmXspKQBulVg6/lE5jBGskyHH55hnyu6Qc6QPnrxMJrxfXSIR/9VB
	Q5Z6iykqyrZl+nzFETYlknUrZhTF1uWoA8jIzYfVb/X+GucMX873HCxSJ+QcxCldovI/z+sDlf3
	1F7y/DZE+qyOqUxGfkejosmPfBOw+OCy411s2mSYXopo/32JG3psLU70Fuw9xd0Oin4KO2jeHKE
	QPBNqVsNWqmr9yGCbDt58wgt1ptRJaHmGZPFLnyOQA1joLFp8TL9cFDnvgvVSfNkR/tdrXvljk+
	SjCJOLM+8x54sbeu0qqz92odlEBtL5ecAxurE3k+7/M4PiZXABHP1PQtInvCwDgugXK167vE=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr36556471cf.2.1797343022108;
        Tue, 15 Dec 2026 05:57:02 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr36556111cf.2.1797343021710;
        Tue, 15 Dec 2026 05:57:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed80sm64907766b.40.2026.12.15.05.56.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:57:00 -0800 (PST)
Message-ID: <f8fe91ae-45a9-423c-9c4e-ab00357d5a6b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:56:56 +0100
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
Subject: Re: [PATCH v2 03/17] drm/msm/a8xx: Fix crash with devcoredump on Hawi
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21472f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=j7bSIOAXblkTJh34fMgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: beP2M1Flk-0eUJziikj-E4IN-Z4QaJn6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXzwqs40aTgE1H
 zMORQpNqveRK6JX/+9K/A0lsS5XMdZ0GDEmnC4EtOKwL3ol9QSnr30rbfo9Ygcxds9aqZMMY/9l
 Kq2l2f1FgLvCXOQO4t4f5BiTw1qgoG5KlEpa2qX95ZyNkA2L2XRpaZqm5gdUU1KESY2CQh8xd4o
 jbicPdn2ix2U2GeP4wCI4AI+3ciAxh2VJvxQL2oKhKtgm/Ywyu9zTN3Hsg7s7kyUEx6C/9BuFl2
 HkLUO4/Ta95ZFVfHNr59nVIy5wGL6R7DRdWmW/THp8BdontF2nXpFHn2jIKDIaMQksjXj/xNs/D
 ba3Z+qLwo48C0NVBHeCg12nmxJTkZNx1ntj4/0l75RmzRmwUbbJDRRQ1FcMDL4hBERN9JQO1j6x
 R1a5ZOtqA8SkmlsDGO8MKGcZFvbx7W4yvDudFWgymRjKK0INPE2U7p27efbLwaCH8R8HK1jzW4g
 BmWK3FTPbhF9eHTJFCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX0/bW2awmH+oF
 XMIrXTeOu9A0SssUgQ9LNGnzS/xJSY+1x8VEJihZykgBZpdIxXJGFmXU/HGB70iOOK3ijL3Cvf4
 EsB16zSldd9CINkT4vtcdGcCpWU35pI=
X-Proofpoint-GUID: beP2M1Flk-0eUJziikj-E4IN-Z4QaJn6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> On Hawi, devcoredump capture reads GMU CX registers 0x20415 and
> 0x20416 (byte addresses 0x3d81054 and 0x3d81058). These registers
> are inaccessible to the kernel, so the reads cause a synchronous
> external abort.
> 
> Remove this range from hawi_gmucx_registers and update its register
> count to avoid the faulting reads during capture.
> 
> Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

I hope whatever generates this file was taught that fact?

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
