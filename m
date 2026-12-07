Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646992;
	b=xQljYs+qmPSg25tJMyTCqKCZaXh8IuKtpzySU4s/ww6nLz2zNz/UxJvELvZqXyfKFjTZ
	 TCt6fe1K1g6gp8Y1xbMGRGmkOy9XxMcTMfw3024uRYhMuHZ1Qx61oLi+9Kl9iq9BLkUZ6
	 kGeMjtV/mAlwATCbpWxwcdm0Z0tyMl1Dug/YN4BePGXRLgGB55ZCoVK5GwMWQgV7l9hBB
	 XzGFcQNNIpf8TpP7v++b5hmjO5SU9xOqL6Z9JoVgIkYfRUnVJDQIYi9J2ILSdtOyrkbhz
	 UrzUqCVU29eaj1Drj5DHS7YXpW5yIJrM7UxnrwGZ4ePJpf0K+CgT4OKCbn8bKDd9JZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
	b=NmyTRXdz/P0LEeqtvJYVHB5PjhkGHgornJoypnOMy4yQo39mKPH3tIRpGys5J9cInmwM
	 SexdsMEBPJMvTS9xVQTWci2b4+aZt6tZCgc0hROWQhujA+cRihjrXbpWgRz5Z5lGE8f76
	 pXuFo/ZzmiQmeEph8gY4URngw+dCKlxZfH3vSVW7oabCbowJImpCAL+/loy4kzh2hdYcw
	 WJ3kDCf52Kc20UMiVC15o9G7VzZo2ctbXKd4lp6fRptWdOR5cYgCiKZCmWgC5x5QTw5hR
	 oJC7Kv8PV6G0HyPHHG8FEgHhWka4/J4pdMq/gXoCFSTzlwerNPD1WPMKNOkVVnuynMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNcIfPfm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irAA9+GE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3621C606A68C
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3621C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNcIfPfm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irAA9+GE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsCSW2889240
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:36:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=; b=dNcIfPfmPanSGh5c
	If0eY0Y99/8OBGqTD13dZyhRn6P6NHzHrUZHRwxMUY1kjxMzBVr5VDnhLabDef0I
	LaqqE5+P0/zZrB33AjU0ghpQQbqjTVnjDeFwl5a/IJHFz91GhhJTeRrbcg5cDGXg
	ysLKnZxvcruYCeeqJ12wmdpBlKHA/zRbacPp3ecLoVHW/xXArJSBjbHhneBgFyIA
	X/l8QZsf/UoFrqlXIDaM/cW1eawkxhZLXE5c3YoMlEiVy2uwYXvPP91U2BYnvggc
	Ubgr+dOQ0BigX9oOwawN4SIOc0tUsU7mfaA0dPri2Qw2+gi6krmHrPTcrncyOSeR
	6bguwQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40bxk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:36:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so5894291cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646990; x=1797251790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
        b=irAA9+GEhGpq3TweHdnrwUp7LihZJ9L8lHX3/qOBM0hLP6i5KHowiPTKnxyASIycbx
         rNFfanimH5CunOfjk/1cEeGCQTZstCXoN58tHsGC5Gi6DB+0OEHGPGMsYckugPY2A9pF
         uF+qxaDZizJg3H94/Rtns9tCkYCKBKq3/Wqp59FMGXFY8ZIZjrxhYKisatRerqKS/lGM
         t5xhLICpBHS7p7f/XLVFLvhI6cuyGdx1WOKNMCSRmEZN38jbPV0TOQN7vy+E4TlL+uge
         fXk1J8uMekTRsK8prReeozKkvKYi5/fXtvrKyTfcDCLHOWnWReDzPxgGhgrbpGp2riRB
         wcOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646990; x=1797251790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1eKZPsjKmva+gNGQQfynJFyimSagPipYV+HwuZthzY=;
        b=H9G47LoAWrKWSo/qP/kjFk2HmMMskxk6tOR2EGqhGUQd0Z+YMhW751ky14qYJJrCvZ
         zJ3J1X9mIsSwcJhJR+hoOQmFUP+aytruW0EMplG2CUTKEbx6j2YQKzHr8eEEJ9bYN0yc
         EAjtPPR3AKl9dGzI/ETehYLif6RbO1TD4GiS4Y9pfHn0WJ284wniBqevCNe7jcX1SBUD
         2bcLpadnlfsLjJsY91qSfbA2KuqfzZU2B4H5UemGCt0JE/6txuG2P8vjomQwicXbvNiK
         2kgL/oooF+0aRJd4W/iROIv4ZZsN2mElAjjEpSGdCJUBjbuShVHDNTHPTNqAvwAbBNeC
         Z37g==
X-Forwarded-Encrypted: i=1; AL+hErEjONgU5zsbyxQATzwzHOhEtaU1iPbfN+JTYZ4SUYw8l6cIYwwWQQyqivJq5MFqy0H18+lZL8ryO0P90mpR@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZDOGCdgpPm0ROTV5ZBt6dXyLcnMeI7Q7rZn7TT2Ar/+PSs819
	Db9YjjDh6FgUN9c7pk672/vtsT/AZ+OSSdr0c3xw34fbio2qXewRPhjAYrrKWriBhw+dHGvbYcP
	iTwJlxsEYtxaAx3BgEYA2po8iZjf403vuSrVywOcCTmy4G44TTd9wWFzGaLVUPxOLaR9E
X-Gm-Gg: AZFdTZcZ0n0MTPa7s41sbJ39zQaBMyhFb/dAjdSdzpRiODMSRZJLj8J27RyzbRobYIe
	v1bFNgZOorbR3tb5JauQz6GFvYshhbtMPXtqNz3aWg6RnBsBVRLM8r45xOjpIyLNdp1cYLqq2lf
	tJshMfTk6APbTS5RFxkjemH8ddPiAVJNbWw1hQI2as150HPz0hsrB2/bV0ee/8lzGyRZLC5U85S
	fFybGNt16GThfyL/+hT04OzlW9yysZDxppkOUzXDul1xbjkwUnc6ytLMV5vTx39FM6Qnw0pR95Q
	F1kZzq1Zse5DN6b8AagNT2w4WhQX6WmZQT04d4IRJ7bJSpr9OSjqC1XFAvj4FPRtpCQ9p7waBPw
	A1p/NhFYN2Ty8pTCTn7Ylgq381HE36lziStUbca52Fdny47PXPancQlQ0PTQjv/eA9j2NqQ==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr84259051cf.3.1796646990361;
        Mon, 07 Dec 2026 04:36:30 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr84258681cf.3.1796646989888;
        Mon, 07 Dec 2026 04:36:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm2926043e87.69.2026.12.07.04.36.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:36:27 -0800 (PST)
Message-ID: <caff243a-7d4b-48fa-9d72-9505697ff148@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:36:25 +0100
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
Subject: Re: [PATCH RFC v4 2/2] arm64: dts: qcom: nord: add CoreSight debug
 nodes
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
 <20261130141919.105669-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130141919.105669-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: g9VFil7fbNMxiISOP7IDm940bliHcfgD
X-Proofpoint-GUID: g9VFil7fbNMxiISOP7IDm940bliHcfgD
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16a84f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=lVO4ji1Jc26qvnnn42QA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXy1dIWaT+GuaW
 2sn1VWProgKGfhSHFMJKQcdCvIk1k8+re+bNRG1z12paTl9b7lhQ/hYJ1yKI8E3MaFOIk1u0rs1
 AuUAaP5gnxIeyr5Okn0JMw+cJc9DJP0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXwt8Ut9Ym1pAe
 soZ9VK2nIKC50ipFmrukV6RyaVG4zCdHWdyb7cmcxcrSWivNseCKhsA8xhLNWjwcHFoVjje3SeH
 sl/8dluQHxlQ0G1WUfxOPk9tJ+etd0EUBsbL61m7XTdX9FNnrlXsfO9nd8qUcpVrqpn7Txi4Hzt
 1wJt8u6AdrB6MC2jUd1nDQw+b6NNN8zbBHoQ05gOZf9atgSJyaSrFyi6H0cAGOgcSOh8a+rOpzK
 ygeFq5rbNVi/zs0wmjFt8kzfvx6S8nq1LkNPshma2ua+N5R7Bocmjcg01QdGeygKXVczcqrrDPz
 PsjGufHw8Mr08Rv2twqlQQ2/0eem+2IC9zotehBv2/WICWMExGxK6kEj4I+Yc/i95lg2MG+82fw
 DUPccKIAqIXSHeA543Adp4cpyEZrRMvuRwEBt0fInJHSnF36UZV5ddppyGF/8ba4tg19VZbr4Bf
 +XfPzh0Y6s10mqhnT7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040

On 11/30/26 3:19 PM, Shawn Guo wrote:
> From: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> Add the CoreSight trace topology for the Qualcomm Nord SoC: CTCU, STM,
> TPDM/TPDA sources and aggregators, funnels, replicators, TMC ETR/ETF
> sinks, TNoC/ITNoC nodes and per-subsystem CTIs. This wires up trace
> sources for SOCCP, BCV/IMH/DPM, GCC, QM, DL_NOC, the CDSP NSP0-3
> clusters, DLMM, EVA, MDSS0/1, LPASS and the AOSS SWAO priority TPDMs,
> plus the DDR0-3 channel and LLCC TPDMs, all funneled through the
> tn_ag aggregator into the main CoreSight funnel and out to the AOSS
> sink.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
