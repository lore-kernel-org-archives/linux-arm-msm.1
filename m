Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303775;
	b=2q8we3iXlzY0tfaeB3EA7kEwnwhPyGVv5o0Yt6+ONkicvkSukm8Jann0luHVMwv/xxn7
	 xKwg62QeGaWnH63ayc8LOg3EcP/ASMDqksgLBApjs0iqp2/6PGpUEWtvxeIQlIXD6i7am
	 cpOnB3w/uZqfLkHGfXJuORmPbSWsudeElR6WXsmgUjPvYf4TT1Q5SbXccqyJbhZvtesRQ
	 4MNhR1NEot6BDgQ+8HjXsxqVEin/oqUkBGBgVCNSRvUQ0BHGKtHS6XttXFPMDF7f5JjWa
	 i4GRhJNn7OMFDntgN8uI0uHbkGbSberWYPEhNkaArVf5FASl7f1ai5uC9EIH36Y89IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
	b=DTOHXfCQoLzvtCRcqCrFM4SLg/hDZD/QZCdbx1C6xi+NfDwSGMTQOsgfDd/x59curyds
	 SfnhwOUgBe2uy5xFkaXE464sYiH7jiAwB1m0mOyKbazjdrmfDe7/4CS+loAVX8glkCwb1
	 iqPqHufjpfTTkJBCw0p6yN/9zzQQVfpcCN9HLqunUMNoMQ0srxpuOJk2YWKjbcTn77uQK
	 XRDTRiJgi27P9B2qxnVD3slLgpRmNsSNdIkyiI0PmYYlKtXe6tNCgqAjNGE9rvPkpiy9t
	 MCGuifhD8rq2DOM7CD9xI8MYNue0gweC6UDRrzweyZ1OfzKY/1/yTLTF+U1Jx6p+Wug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh2NNrxP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW1s6dIF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5C2606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D5C2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh2NNrxP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW1s6dIF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGDAV2283130
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:16:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=; b=Jh2NNrxP0pEhHcK0
	JYyJ9Huwt0cXtBTB7B0ef4vrm3YIz2rnDBNDYTmzX24vO0pv9SAVjzUKKxgf2c6q
	jPtuzxwRTv7xFLEnyFwkbFxSvC8hmYpwjuqQBskLIwgq1lnGGG1T8HCYNlbtA8Xb
	11BjDDTPrOuj7n1nIaPPYWkfBPeUBQgv4Zx3r4+e/h5fuj68Aj4gZe9ek3R0L6nW
	XMvPSS0ZN9ZVbURoRCFYjqMdIAA6sQ8uqQEDsy07tG+F9+qkPY3dKNbKxaMMoSPb
	ULGLnB/27ZrI2K3Jxds73i0+vKStnTOeqQ6qAu5cb/qUsJIwTmd5mWy05Bs5TfN2
	dO1Tiw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29kut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:16:14 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d659d9d106so593711137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303771; x=1796908571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
        b=WW1s6dIFI9iJkgCo6D/XNTYvogwZEO9S4R/Dl/sWWJiop7dAdrEF/BVxNFi/MElE5N
         BLhz+QnKX0r83bituSDH2s8ZgccCsgKsAY3t0BQXDFRzGZ/vUoYppAJFnHqeRo6DZ4Tu
         c4YdpVAE1tVY9qhBD6bD5uaftVpfRDQKLrQO+v0qqSsEHb8VDqqTt9I1140kwBvEbweB
         xKB5FBxbn90kA3Glwo1Wev9naiGQbAqKsWlEcaoZpIXYtRiM0mWgRFUYXRQuAKIIcy13
         6G/mp59j4eq81eM7Qh6c2EjE/oVMZZI0fwy5XCy9xcno+9jiHsJZVgV6fSq2b1vFK9zN
         sdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303771; x=1796908571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
        b=KiidIGOHBa2z3qlRq8F/ESjgdXB1Oo7I9cqpmKRYnHLnXXYt+Nj0R5pVNLEZk7UMPT
         aRLlUtO/PExQ+F1v6ddUTna375POEdjOPV02eietELRXoQMZ/iegwU6vonEyj8qv4Ei9
         STQ+PhOTOKWkAdHGjaxc/RzvTJTXbOKwyct1Qd1lYB1e/z2VnUI/K5ItJOvcpuRdZpFd
         JBc5BQ6WdQrl4kNyXnTPp4asZfSj5bZtaWvMYZVm/Rtql9ogoOEzYoHjQK9h1HN9Qk3+
         Jdx0ujxMX0aoEg4efSTGtMSdNpPJtB9vIZiyGuqbOT3PNxlqBO99x1gxiirYX4D7yYTk
         8FVw==
X-Forwarded-Encrypted: i=1; AL+hErHHL23um8559MXwvmXFaALfloK+pdHY+v2VKBXc6j5Nuk9vgyIdwMUEQMj904xgKb527eIBbsew5ggeF9W9@vger.kernel.org
X-Gm-Message-State: APuU4Z/yhdTTEpIsGCuF5JskK6EBaEjbke22GGpsU/r2LbrtJx/iQ2Y5
	MO22is8AG6WnR0cH2M9gwdJfJfyZg7P6yrcvxHyR/tQIAH3CL99t2WO9AKHv11KQftm9D4D8Wi7
	K5LTlsKnsqYuqPxr0fiX40CWx/JPsOjEUkN7GvQlkQrZgx+RgzWH1cGe1iE9vEp1xeGTmysxPFI
	jG
X-Gm-Gg: AZFdTZf0cXrzAExXhQ4DdcOKn7KrRl7MwfnS+46sWfFvB5c/mgg2MjEm39tgbZfCAKp
	66qvSxxa66DyRW0/qCvvzJcUIIu0z2wMthTSyW/nOkWHaYHzLuT3VNbkNt5K6sXHnq8bzJk2UVW
	SaECEDnCWDAxNwmwVhCxNtal55aF7pDyJ/G5duuLDk8G3Tr1BS238M3zDegWLk/tVPGrsrQAqWw
	IIr4nid/vJhhyg1CkrZwX2lu9D6m0Z1NtNjDo0PBV67EmlU4dGDpA7EGx6rxo0PPHyLwMdIL5xb
	gysbQZFGe4Q3dH1jsNV0z0DFu4DquFVPMF5aQp1TXw/l8/ASObzpEeD/pVc7FFXYL29NVaRdyAs
	E+lBA2xgzyAY0VbTZaY0+Kp3/SjqPvFNSyueP9MTXuHtISHf77bkcU3Wmo+mLDaqkSs9Tzg==
X-Received: by 2002:a05:6122:5312:b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5f00faf29eamr1157833e0c.3.1796303771325;
        Thu, 03 Dec 2026 05:16:11 -0800 (PST)
X-Received: by 2002:a05:6122:5312:b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5f00faf29eamr1157775e0c.3.1796303770816;
        Thu, 03 Dec 2026 05:16:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1532982466b.6.2026.12.03.05.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:10 -0800 (PST)
Message-ID: <a25c4165-30a7-4d47-b366-de34515eacef@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:07 +0100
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
Subject: Re: [PATCH v3 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX+y4NSzpQ2Yeb
 UE0qft62uVIPTKUIn7chKaAVdqmtbyLBnKJY9/63SWFqRvINZ9OzKfevt/qEmEu6YMCHtkUSmyI
 BaLQXzWaQswclgmjwF6Tokme8YZIZdcXeTxsAR2pCBImhkTNTkOZhPIC/1y+q9s+Q+MagI51Uu2
 IH9Bp7tU84E+/DhVg8N+uRuRY+Kdfj8pBjsA8tP3uvm11ZBcM54dHQFKzGTyTMhg9L7wBtT/1hf
 EsIqw1WONqKWvEFguRjcDWHTKmb6VqfM9r7YbZjWDzSl+cGDHSn4wmFntGqNsubktPW5NdWFtQM
 XiXjxLMm73SDtlIZ/bV+xOfkClbE8EExdOuzSlyoX1VjSSzDKibT2JAFkyR0GTNS22DLZPBYwwL
 Ai2OzrhyZcsRr5EBUboHWw22nqu4KCrys9l/pRvWFsBytrDTxEzcu9lq6FWGDLKBfqZ3MMnPcVy
 gV6Zryh0dYYVV1UBQOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfXz3ldltX3AFO1
 beg3t3QD8ozgzQMR1ulau2p94CDw5wAjpn9eZ80P1wvzs1yl4Mz5TasAPvPqx8MvuzclVniAXAd
 A+/lTaMePXTXd/8K43YP9JCRNZstVCE=
X-Proofpoint-ORIG-GUID: 0VO3Vpbj3OkEe9BxLK8LN6v8RZ2uXt0B
X-Proofpoint-GUID: 0VO3Vpbj3OkEe9BxLK8LN6v8RZ2uXt0B
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b116b9e cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=g9o63O9Tno6azJZ3u-EA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

[...]


> +static int q6v5_socinfo_publish(struct q6v5 *qproc)
> +{
> +	struct modem_smem_info *info;
> +	struct socinfo *socinfo;
> +	u32 plat_ver;
> +	int ret;
> +
> +	socinfo = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
> +	if (IS_ERR(socinfo))
> +		return dev_err_probe(qproc->dev, PTR_ERR(socinfo),
> +				     "could not get socinfo\n");

Sashiko explains why dev_err_probe is a bad choice here

> +
> +	/* hw_plat_subtype was added in socinfo format 0.6 */
> +	if (le32_to_cpu(socinfo->fmt) < SOCINFO_VERSION(0, 6))
> +		return dev_err_probe(qproc->dev, -EOPNOTSUPP,
> +				     "socinfo format too old\n");
> +
> +	/* -EEXIST: the item survived an earlier boot */
> +	ret = qcom_smem_alloc(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, sizeof(*info));
> +	if (ret && ret != -EEXIST)
> +		return dev_err_probe(qproc->dev, ret,
> +				     "could not allocate modem smem\n");
> +
> +	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, NULL);
> +	if (IS_ERR(info))
> +		return dev_err_probe(qproc->dev, PTR_ERR(info),
> +				     "could not get modem smem\n");

We really need a size-check here.

> +
> +	plat_ver = le32_to_cpu(socinfo->plat_ver);
> +
> +	/* modem_flag, efs_magic and ftm_magic are left zero */
> +	*info = (struct modem_smem_info) {
> +		.version   = cpu_to_le32(MODEM_SMEM_VERSION),
> +		.major_id  = cpu_to_le32(PLAT_VER_TO_MAJOR_ID(plat_ver)),
> +		.minor_id  = cpu_to_le32(PLAT_VER_TO_MINOR_ID(plat_ver)),
> +		.subtype   = socinfo->hw_plat_subtype,
> +		.platform  = socinfo->hw_plat,
> +	};

Aligning the assignment operators is 'eeh'

Konrad
