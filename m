Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728267;
	b=SMyElOo14KU419Vq8kFxxSTeiyKsXIG9KxLk1Tn2LJ9h1XTuwQUvXv3JNTzrjdBg7mNn
	 nLyu+QEi9o1JA0dCknVJZQT0JvwayfE2HicJTt25p8xperCa2bWv7fwZkdhEzx6Xqp/kB
	 YJPhH7oMMZ5rsgJaJ7VTmaLiA7vDMv10Mr7mRD0srToNhBVEWJ3acDNDDaHiyCfoOmNAV
	 9CUhsCMXbt5ePm0uFjR2lMdO+QMUuQKS70ykLaoTEOctvmBya02BpArtIrMmhHk2uoxUu
	 zTmH8EqnybGfBQD+cENXdXDje8dv7HEqOJzx0P8VDsztXS7zFI1Bihs3773B4WPLIcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ts7gVeRE06ZMWHm62y1cTuQv9p43h5K7HWuebNyBDwQ=;
	b=uSj2ecfAzN7BbcrzzcZkeQkSWyzCVi9Wu5OapLFGWdD5kW2DPgmDY18woK9DXH+PPFYN
	 KhWkHX4tIBVqn/5HeztIeMnGHGAHGoLdu/GFKZ0fvmLKqJU3oWT/5Q3vDbws4Xs79dJGe
	 H8TvmrXGBAXYTZb2CBw3GzWtoV0y3E8En9agj1XF/ngml4XlRZZU398Ans8xpl9u/G3i8
	 fx/urc6h00+chUJm5qK5uP6qymWlTMEnKn4Rz4MCqtTgWCARgWRk1kPLdwX+I+A9qn0f7
	 icLamCQzRf5jSPzLtX2lYdoHeNJsBSjF6vcneyS16gbCsHts8QWLtG5tJxt6jf7HhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fj7XrTFK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJI4M6+7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BF2606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BF2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fj7XrTFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJI4M6+7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8644pl4098315
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:11:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ts7gVeRE06ZMWHm62y1cTuQv
	9p43h5K7HWuebNyBDwQ=; b=fj7XrTFKsSkjcBeWi9S3QaIzo+DWTfUOREVSzPgO
	McMCyIWmJpg4E3NF3Lcb49hrHcug+rASiWFqwqmfhgZYv3knny2Q+6lgW1l9uX3c
	9KPFVFGavDoC7we3vnPcfHI6jlv4yllEGS5pWYQBW9A/GSMzJ5lbonE+WxXdRDhF
	Qb+bnIPhBZ12cCY4sOZWY8c/l3DfceqOUjp95Wznqf5mkiPuHiqnFUISz70TgHFP
	VSTp2EheIRjBe1+7bhVFDkV+7XvqNgbeZNEbFHnpwBNsRUy0DWfohunuBj/K7C59
	KkSK8+uP05/h6lB4j4aO+Nl4XptgufioA6iuasvA90ICrA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjmna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:11:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so793096785a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728266; x=1797333066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ts7gVeRE06ZMWHm62y1cTuQv9p43h5K7HWuebNyBDwQ=;
        b=IJI4M6+7sequ8U3i0YSfPyKV7q2iNHAR6B11x0ojGSkHKj8Z1v462x5QY6dSFwJLU6
         8A9YufzT7orxa03ojTxw3UloRg0V0RqbluqF9vlGIjDsdiTSUg6yashqrln1IiRjMAdy
         2VlB/KSwDWGOBno83dmJa6g+yzprkeEI+jUni/UFLQ/eah5/pfTwHZYP8vPfDGme8PRd
         lb+XL3/7gE10mtLuyFHQlGEx8JnIbR50PUq4wDAqT6Il/cht1SClYnB83Hw4wUlW/8Za
         rMmmgEFkqvH/CpYbwzWV+Zk+MP2Y1ZfaeuWgxHn1RdCll1/+7RS6bqbtt0Lg6hYMjv6X
         ozyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728266; x=1797333066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ts7gVeRE06ZMWHm62y1cTuQv9p43h5K7HWuebNyBDwQ=;
        b=goVxRfje7TF8QQSGlz2Sf2osyBAzAQ2wow8Y1wttJGn50SG0ejkd0oGzyZERNGzX4n
         Nnn8EJ5QiPai2+FMyeYI/94UJDIt+39R0woJDOGjNBOWK7/MMlrG/1kie7hRs129TcDR
         h0NzDLLuB6YBnz33WKHO8hcfnYLH8REDrjbFSyPuYrKTlZGHlODo/AtWmTBzlqpKQf2h
         Vn88SI5P+avpWdDFdyih+k6J4lM2YUh0dQAu3ys4futgrMeLw497jzN7012o5srvNYM6
         ZGlyJY8jV+fX8ppVMoqU1jITQQr8EQuuilggBlyv0Y8TILUxAfb9NnMfczFrXdCZ5BY1
         QzLA==
X-Forwarded-Encrypted: i=1; AL+hErF4wfJms/bJk/WAvCX7P2J0U5zBvEQfyzgXtALhPOp4pNS2x/szl/wMKbzaBb2B6EVemWhHqv8sTGkAib4E@vger.kernel.org
X-Gm-Message-State: APuU4Z97cyQkzVhMjDN/xeuN7XfVMdW31cITEhLcmMj9wlwQZ3yM60q7
	+cB7XaSrNyxEsJ5CQUU/j72Z0zLHg5X/WJrNNYtqZ3Pd0zz+DBqHANsziY3jXbRLwX5YVRoXzo2
	XWytYvfiaRkCn60rf1iSapDMo9fUYT3JG3Fld/X1mNq5lNgQ4Y+ReBo/BiDxISfNpRxdd
X-Gm-Gg: AZFdTZfXNT1/rZPhRElZ45xSW8lgT3gErwJbwuhEHsLU9vcchXwklgVIrf0aFs/oxBp
	wG7eM70YIlzgGc7Pxfjg6QVTt80CPgRTZbDBxG11cwXJ5fPptvZegIPcw0hmd/U9NqH3LJqKQPW
	tIkGxkZrJ/HUeywJ3Kt1UhDk+DUwCs79drbNdxNyUC34ZIO+WI90CYp9OWQu7lwbIUbmQvEH9dg
	X7Dc0RyyZYoH/kRyZqLNu0ttTgfuh8tp+8lpBoSQxpEV2UNg/RoCqU9OOjEYpUXvIKcqgxquvAD
	ppjYwOuxYimPw90P5X4REo43jFVcXh0aJjjEnTYJqWYzfyuj3pTCgE1ssJHwNB0x54P2IISmvdV
	DelBXQGGEeZnqhVuYJ6RjOEPQ5SH6IeDDM3Mf51dRQ565jJM4RmGTGkpmATS7lw==
X-Received: by 2002:a05:620a:6842:b0:93e:fc4e:c490 with SMTP id af79cd13be357-94a827e2bb9mr1946385585a.15.1796728265429;
        Tue, 08 Dec 2026 03:11:05 -0800 (PST)
X-Received: by 2002:a05:620a:6842:b0:93e:fc4e:c490 with SMTP id af79cd13be357-94a827e2bb9mr1946380185a.15.1796728264803;
        Tue, 08 Dec 2026 03:11:04 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bb884fsm59389355e9.6.2026.12.08.03.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:11:04 -0800 (PST)
Date: Tue, 8 Dec 2026 13:11:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/4] arm64: dts: qcom: hamoa: Add CoreSight nodes for
 APSS debug block
Message-ID: <pei2n2zc54nw6nso4ecuhccn3twdgw4mkamtiisrjxp4sbdx73@evg7ezjzycua>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-1-4e3f42b072e4@oss.qualcomm.com>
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
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-1-4e3f42b072e4@oss.qualcomm.com>
X-Proofpoint-GUID: AM5NXoV4QgScbbAHARCu7wbPd98DrW-9
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e5ca cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Y4ElfvY1W1FPfAZC0MEA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1A4AfIR7sL2R
 rvR96qkh+sola7hbQaZDr3vYTNZqozmdTlws4Kt4Z2raCA3+iAgnnLfjdDURGd7eQrfD6PmCxKu
 FUKl/R5CzVzPbLAnT8vhxIdNVIqAz0A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8M3CaQPdV3B9
 YJKFo88sJTZfS1ZIRC1uLhoPJRWu6ggKy6udYybmNCTAAosZ5C02ANOCrogYmXGufiADL5RLGLy
 3h4H6aWcCQe6Kiqqc+b9wQEUuJ3vmHDDHMAPHE/7zyN5I0cta1sY86vRbLGp4NFUO8jbSrC5gl7
 osTJnAtYQHPy/z48SfT3IMVlt5QC0Wg18n2SIr+SumWnzdarS8a7Vka7hMvc84da4HCZEhqvjYE
 vblb6MKspJrHv7pMrlLaPlelIJrLwgJe1q0/eTCOoBAo5C3fogoauwlZ4ge3yaUHlxtaMrJCebv
 hi/xzauoB/G3BufyExTQGkObjuVypAfiR4jzT53HOVLRHqWERTvEs6IkLmARq6x9VXjQQfWjtr1
 OHmHK4KfH3KO1SkWJlY0h0MtjY7dnLSMApMMzAj+lmhb28FVKbr6UEqm4qRGcKQxv/K8AKHG0PY
 hMNmT+qxKt8iVogVYjQ==
X-Proofpoint-ORIG-GUID: AM5NXoV4QgScbbAHARCu7wbPd98DrW-9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 17:57:03, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster_pdN domain to each of these nodes, so their power state is
> tied to the CPU cluster domain and the runtime PM core can power the
> domain on before the devices are accessed and let it be powered off
> otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
