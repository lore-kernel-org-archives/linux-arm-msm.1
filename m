Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359761;
	b=J3kB6nh9T0izpN8e+0Zq48X/k8zNsoozYqrmOiA2FXQ5dDa4d0dneHxfvF/iy8jfHRqJ
	 e5O55DxCG3STWQFwul3ot4brHY/4e68E04uRe2jZxeUHotk5ig7WSJiL+RsgsIIC4jrRv
	 EjtN43tgzKH+cYmCZ9RNGlkJccKbFs0aJcL4/2jjBbXmLftfkaRB96eKbAI5EgtbGghGV
	 p12p5DkK8jK7WcvZ5iix/cbs7CQMhav+fABXAENkTRER/W793CFUdLYeg1TxTpYnbC/Aj
	 6IPXTdWwyPTR/VeuHhnTH8LZpEtvSdaatTy7oU4VOWPykFJSDqvV6FXdq/fEhebcaKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
	b=lZio/RjcCbm4I6i8LEHpyjGnPiPZjxZXoUyWDKiIitYpBGjRHBQV+9grdCn/2D2Pp73D
	 dh/CsEwVQ5GmGbLy3GPhvP0cBsI8jyJaW24fgv0sNVaVvEEvDI1gztZDlccS2Ca0TTqTG
	 kGjOIJ3TULep8CBKDrp029Zr4igUVKjkLr+tDhZir3m/eSRA85DblUcoG15HXHomYe5ox
	 +s/sk/7EFYmAiY/iSpu4vBel5drqxwuw4BzC8MRQ1bzZbLDa15qZbwsCxZ6ib+MKhnNmB
	 l8di6Q65t9dmGLRe3z4DvTshEoyMRkSb5vcQeOO1+hi1A0xr0NOq5dXcnKt2xhQOtmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkRQFji9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E57606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkRQFji9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwdFr1006631
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=; b=QktTJfuFkE0AHW9S
	xpwJk0bKVQriI+3SsX/wZNvZUn24RhdqtRWQ6Uwo3y78ukXkeXjkfeNGDXQP/s6P
	/nu5ZMMKRAEl6M6onvzvNiI+gYCYHywixf8RN/+n1PNZGTyvqf73XiDhRVupuW7p
	kXP6/1tHUUq7NGB+1nYIs1/2tZsg4rAM3i+rjYD9/vr5m9qnd4ESB3WWFT/1wkvI
	atgOTkFl/e/BRw92t/0XK1EqaLjvA/n38dPSRi8DVL8jSFHe+EbeeS5thBbDj38D
	wODcf41gRrkOiSJBs3n4+Snvn/ZVUMgoPVKMYqvpBIYrK2YHLc+vD5BkyznU0587
	omO4NA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgtwf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:35:59 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a137c61bccso235582241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359759; x=1797964559; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
        b=YkRQFji9iKTtOA09AbWwWoz4HyWfLOGdMXdqTdDAaEbNKYvrjWCFNuVzCpUKd3AdQb
         n1FhH0SS8vo8J+zXDPjcq1V4UVp2luxnIvrsuNzJyugWALeXrT2Gu/bShVBs/UaZVzcv
         znvcT9kL0kE/hTMjHhdZfHgKHiKazVSrc4oXNkr/97rNk6J7OZ0NYmwNPkQUVw7XWgiC
         FhhQO96aqXEIDlH+iquQEjXXy9Dro+Sc712dDSFy9LpuRcpYHk8grQcnwUjboZv8J2In
         fHN4T/vbJpm8lFrbTSrKARBqzsKyoB+JWCr1oXki1QLr8OqVjxGQqqEBOst3I8oNQatX
         AyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359759; x=1797964559;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
        b=mb+oLKs2QyQUEE+oZ/BstjVEH6K77ByD1ctZkGOqU/Z1ze1I3h861o2UGI8fC3GpSo
         eEiRvc40yaZoShI2vLYTuh5isOJtcXUIIcYHoTk0QBXWrJo1PRqw5iYYGpkJs+YrDLvi
         lj1pLwXwd1ZGcNflhGTuZqutLcMch/vOyEX5GrCCZQEvYL/GkGHynNcl4uy1Y8tJ6dgS
         u4dF7LRCotpGIOkF9SKpsBVEl7PdjIWVnOXbpdrzTv2sS+zH280+PLGQuK+SCLJxrdYE
         C0MauXQdfdimRuwxXaWHKRfW7+BevndZ05+daxOFyT9uH7znIbynfou7QJdC0qmv3rxn
         rsgg==
X-Forwarded-Encrypted: i=1; AL+hErHhgQKVvtr2fTbujYSKaiU9hGFoZo5WLWGO7jNDCk4hyjSYgJgyRUGAcxLhk73gF5V2lB99ehwvBV/bKog2@vger.kernel.org
X-Gm-Message-State: AB4q+uE5Q5hhgxz1hxX0BX0MkEGF3GkmGsnJ0pKdiaEOfar3aLpeMHPF
	5UpL5AeT73+WM2cYM+B5TBmgZ83Y9nanhP5hAo7GWC5387TCeWcPCT0wEtRLwHqFvAgXdEWFExW
	uXdf69/bc5fa8X2q+/B94/gqafrCQaKzsh3qeNf3xrSQiRbuLXgWXfe16IiwgC42RKt+2
X-Gm-Gg: AZFdTZeyHtNW2MlI3V0iyLM9eU++8GaYHD9yUvedMf9vyvz1/e0stIddtcUUzlZEScK
	q/sBMdXXkCkMdKu+oypI84JO+XhsraCr/Y6noN0taYrF0GQA8JBII5TR6hBMS4RNNwynz4AFyNm
	ae7HUFNS2g3f7TB88fAkub8sLc3x3KyspZffrR1zFm81yanaNOIsyNpwj8h9evMIGnxzoDY0N1G
	nzOv3wCHXHrcDvCE8/Jlgiz/d7U8QwI3ENkrTLI3VBJkJpDM9544yuyd8WSq6avisVNOMnh4PQC
	wQoEV1PrwkKhJnOiP6JQOOo+CITiI8QJOuy54J2PrHnIWPpc9SicmZQGAYl4DZpSPXzp/Omd933
	SYVkQPUyK4OSSXme3Q20Rg5vTHRmUypGD8piLTx8yiR9cBYTtVzuG2n+8JLAjJKMSgSsscx9trw
	==
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7dbd021cd8emr307148137.19.1797359758732;
        Tue, 15 Dec 2026 10:35:58 -0800 (PST)
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7dbd021cd8emr307109137.19.1797359758005;
        Tue, 15 Dec 2026 10:35:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b994ad4sm173975f8f.12.2026.12.15.10.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:35:57 -0800 (PST)
Date: Tue, 15 Dec 2026 20:35:55 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
Message-ID: <5e6dgs4tdhd5d2f6aaoletawdknwqadxpmvrwsrs23aw5osuuf@eol3j3kew6ky>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Proofpoint-GUID: 71-F2BJ9H4s4GwmVI1oq_zZbZ0mqMGA4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+mPQBhKHMUMk
 OSn9j40dntttCeXNmSGuB2hDUbJxiHAgJEJDEcVTj7DMsEJRhsMiXaRwfomD0yLmahFXwadWmA3
 S2fyH5NPlQt112ugY8twttvPcERy8U4=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21888f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0G9W2rnZtYu6
 bGe8VhAK8VjKXoCC9Dj4aAsu+exXtWpEmpn4ukrvIlzFpcG/1EtZQ11GAXs1uybhfwUynfFjdWS
 MieZpUEG9HZ33MJToM8hXqUG41lgmUja3DzkFVkFqraYW4oNmfnGhieY2W6z4C9IcXmj/JVe4/A
 tattb0BHp62asLp2vz7xOx5og7ASV5q9k3bHLZ13V7g39Q/KTCn7+ejoo0xwVTQ/UFfjk4gniTL
 blUxgv9InCnB6Yq+0tyeHcss5iaz+4FDaSWD7W4mWqocKHCIFPcbMulkCM10IvNPZtEoG0BslYj
 VhvYBUi/e2Vu96VoxdAvFaB2FqDmhic2NPFe8mAVzuCVKvS6DSkJSDdFxYruZK1VjzsaORQpNov
 Dk1cuucXpYTT7P9+oqely1fiGt8M9H764hIq9Nko6SFCWnNakC6ChmeSdq4tkOJzOqI9a1zZNh9
 YwZ4BKiHAzuE9llYRnA==
X-Proofpoint-ORIG-GUID: 71-F2BJ9H4s4GwmVI1oq_zZbZ0mqMGA4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On 26-12-15 19:00:41, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
