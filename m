Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284856;
	b=0mZNKXHPzRpmi2oKVcDQij/NV5u4CAf8MPzEPZ0aEACAvd6HnlnUM5c9hP6Ms75/GkDO
	 m/O6hPiJYyaMXsOr0YtRQx+zGPogtatESoCBr0TU2Ampy8YgNBD2sRpwhfrT1F3WIhmSz
	 LTynZzcu731CHddNzjsSEbP7gQVxb5ohVJFmcqBpTe/tqGJkGnOgQQ0s5kZALSxkcX/Id
	 27k35FpTpvDYCPBZLrdCCkTHweEBYT+3Ee9uEjHV5w/Sn8V4fz6Glku6LolCfMNMIAjes
	 C/H8i6dGgfkssk3xVnj5NbqyaQjFqY0e5SWPnpYpj8VVDWND819uqadCHvDrOwnQg+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
	b=NGPJesS/hapZm4InDduqFoCd/+0gwXswDYttzvkIsnGx2vWShBLvkdTWA3soq2HtdB1n
	 QEAZxe7I+CY3O49kgvAW1Fj19w5SJNJTxoipt4m/e3gZKhVZsXaGCJ0GTaT0PclDIEo4N
	 zoJHypiYdplVjCCwsKR4LiuMGS5HCnl5bHwKXrbZZSUATMZwD/CdMCl2CZtkp1CZxrzTs
	 fBorqmZWHKmCBA+ICSDf4OaxY5LXp+0qAaCyX2jIXMJV+LP3uHGoA+IK80ymoHNVYQu0Z
	 rgWaywWG6uTJewktIB/Qp9MEqPr5nkA7DVzydSTjpVp/ZUIXAtGtDyGyt4xLzyZwYtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDzq7tYT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffj+CrzO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F51606A321
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F51606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDzq7tYT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffj+CrzO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9KKB1239208
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FpgnWrPkL+ZrXfvfPNaajnar
	wHXvVewom3D/Z1FZV/k=; b=FDzq7tYTiwMDxZCnmcldg97UzkEqdBttGwfM89vV
	9QKvnvjQjqM6uoxZQnwNv+3AI+LcRH9A/AOKao65kSehfSbZHLqUAhtATnqEJQ9F
	q9qKDfhNfcrDUQQ6FJdrNrt5LNsIWVEm3EEhF3UJj50SzX0xrdRVzflnvQUzRgJo
	dLZI2Xu1j7vnZ8TB4F9s0ax2KmaBmTNIX3QnTnpbkedo1hhQbh7qUYMeX6KcEuPu
	yIcoQKXkUizXPDWoO5MGl9Agxiltj/hJvslxyJzNkkPIra7S2nR+ydwNgjAvlcRv
	EO15uovY5AkbEEQOCYYAxzqqZcHojlLwk7k6mF76GUA97Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2k2ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso57551cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797284854; x=1797889654; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
        b=ffj+CrzOuBxSfIM6uCMiUEIZXdWomn2AkrHog+HZIJS6fCh/7CxLDgQrBFSqtds670
         B5cex/2MqORxcfA2XdJPU3DRCi6mHW7DeTdt9t5LO5eq3BrGyRNnSxL0wQ/hI8SmOs1X
         dXsmmyUHxVwSzgL3P3MP7shVA5qZjHVCoySpUeA63jM3EkHX1PuEqDTIAYvUSpnOS2WI
         KTr50w49c/iv1kFGGNtCdW799EN8zwRIvycQsfJO2fNMVoW5TA1+Um9/qLR4MgwAmeoZ
         6pZ1mhgV7VErPx+9s59YDiUk+YfpPJvvIys3h9kIi361yDhR+Qv4KfCpoRC+4kcPiB5v
         Fjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284854; x=1797889654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
        b=e55W9ZJ3sPZ5wrm2TMBwxZ0NxLVK+vrU1gWgOQ7QuIGzzEnWf+hNHYGCQoiCU5LBQI
         rRo0yt7UqXT3gJGTzpYGNw1rz37y3VfhwJFbLfpNp54WpHkinY8HbI6u7MJHS+234FPe
         dtm/6XOUMmEOCayMz87pBN21OJjU6cMOfNTS9CKtKUpZvCS66BVxZxWtO72PqnIXEkDV
         zOh8N30Z6GjDiOhfyN5UIQ27fOelK/EGRLToG9UJj/2//ax65kXxWemgQGQD4n04iajl
         +Uo8OYaRu4/C6zGJhcJnlPftQlkmnBr+XfEQZqIC0ZnX2HKsd8M25+PfDbn0WSdpJSOb
         TWlg==
X-Forwarded-Encrypted: i=1; AL+hErHeRBa15zzMQveDmFP9LTC3y1EIyuGvbdCYyj+/UccPf7Xc3KyuHIwB/da95UmCa51pYyvTDXSHola3SzAJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9hd2ZQp1lLCukrUAUCttJEu7jk7ZZ8Rqn+g9BEG6y7IZrs+Zqt
	DbP2qasJxqCBrPGzUeMs8Lk/5lb9Zjw/hbIqwHs2ms6HOwtSyECgI9T+xQEyqn8d+BOodzHpOqq
	TdEHLCyxXy0MhvRYqy4w7dE+ywutGfXMIkwOZaFkaIW2lS/BfAztC7PY6xgVMWlZ3wFxp
X-Gm-Gg: AZFdTZd2gVlL0vC9SJN89DmQcj3cz462aQqEJiBtJj2IjFQIUmPLms8YYbK2HhJNBf2
	LmVLK9QZSugONl9O8PXuqA4p9avgya+8w4wdOU+Qq01dKYWM1QXdedx7I0xGWhY5kAzHX0or923
	K/ZMvIINwMvJQazbLeQtuST0xMq32LhdgY4yhcocyA4He5/7dtbViqh8NOu8EOWIFpgXEMGZ/2c
	qgLCcEj2kdXwqUDKzX+48dQTMWG+MaBKDKEQ225d1UnAO9irAQEKTGjgTPPb3vBtlUWHT1q1fpr
	/qCTOZin1MY2cq1WKi3aPu/TXVjUA1BalTt7Rof4LhHCOaKZDXKu8+PZHGgr4e6OV65d+Wnx54G
	nuNKSgrd87Z9iLzOiKanSWhceYzhjaibYwGrUWe4yRdyva8PnUdCOl2pwdUuDUsIp5Jh45UzO
X-Received: by 2002:a05:622a:1a8d:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55eab5df90bmr134668521cf.68.1797284853857;
        Mon, 14 Dec 2026 13:47:33 -0800 (PST)
X-Received: by 2002:a05:622a:1a8d:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55eab5df90bmr134668081cf.68.1797284853231;
        Mon, 14 Dec 2026 13:47:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm1518935e9.13.2026.12.14.13.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:47:32 -0800 (PST)
Date: Mon, 14 Dec 2026 23:47:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
Message-ID: <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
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
In-Reply-To: <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b2063f7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RG3RvxeOf2Uf9bMwX_8A:9
 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: m5NJiThJS_IHMWNQ1dEiKwBGJoaLmKCo
X-Proofpoint-GUID: m5NJiThJS_IHMWNQ1dEiKwBGJoaLmKCo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX9eAneQjcPwr3
 h1ycOkTBrtf9GjkGWE+Z8AylfrRGSAdQUxo49vd97hoQJPYaYhvivTJDCImLRrs19fL4OtO+xNU
 Vh/D12Zk4eAPXE8FTuFSVXVgBvVfHqCk8+JXG4Px1IJ/5gCmDAmnl3d9PKu9cD6kVfU+T8W0lNF
 VWF4sNBY028xc13B+ldWm8i7P6XqYEMUVfr1uKX/sjATs25jEfAnMSx9fjoaJy9HlaX9fJm0TBx
 q57Jvf1WZRnJBPbFAsE1hxY4ZcP+3K7nkh6/i9cY6Mlr6zKLNldcipkMEH0SVAIGcg9lid3pCqt
 jvzV3pQ/xh8DVNFgONyMWbmw1EwZeCi9YhEKKzqxCNPgpchQShoCNt4rmIowkdx2tcJxnniB8GN
 MRQUwhpMRdK5NfaRE/R1uQL4QWG4e4skEOVCU9WkDqm0rcfEzmnTTTpXmqgGQjKuV6Khq8wft4r
 6o9VGBAfMi0aEeOCj3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfXxxg5gYO0wl5K
 mDOdx6vGGFQ43OBBmKijXxaatUNDn9XbmH3NxDT59YTUZIGT0IJa+zKpI8QjSmuWZcrkuT8v/RQ
 Mxu63XYg/t7UqG9G7hXhM9pGaqWLqdo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140086

On 26-12-14 15:33:11, Konrad Dybcio wrote:
> On 12/7/26 1:12 PM, Abel Vesa wrote:
> > The alpha value of the Zonda and Regera PLLs is a signed fraction.
> > clk_zonda_pll_set_rate() accounts for that by programming L one higher
> > whenever the alpha value has its MSB set, but both PLL types use
> > clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> > For such a configuration, the rate reported to the clock framework, and
> > so to all the children of the PLL, is higher than the actual one by the
> > parent rate.
> > 
> > Add a recalc_rate operation for these PLLs that takes the sign of the
> > alpha value into account. Use the alpha width of the PLL to find the
> > sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> > alpha value, which share the Zonda ops.
> > 
> > Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> > Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> > Cc: stable@vger.kernel.org
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> > Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > ---
> > Tested on the X1E80100 CRD, which boots without new warnings, but does
> > not exercise this change: the registers of gpu_cc_pll0 read as zero
> > while the GX domain is off, so its rate is reported as 0 either way.
> 
> You should be able to test that on an x13s if you have one
> (camcc pll2)

Already tried.

The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.

For camcc pll2 to be used, it would need a different sensor.
