Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326829;
	b=B67oxdgjD5/U7h6xmHKbqE+W+cPPEwFazEEXD5rjD3A+K96bug/sKUehK1GoiudQ86gV
	 Rjl2rrVeCRQ6/WAziZk7715xQ3qlGGyISKP3X1ZflQf+i9a7SaRK2HyJQhAwEljVKFw27
	 QLk/0jXtEm62NZAv2ZDsDeyoGwOf+pW9Jw2lJHgdN4key0pWGkQXYM/Etfo6UB0KaIkdT
	 BQctuR2gwDtueEKl21XiDpyo+P7qJOZ2GsX+YuwNZ8m67wlLE8kEtYMeg+oWMQgkDzK59
	 B1NQHLvfdCp/bP/9MrdA40c1JWB+eNI3G8Rt07dUujdtPsb7swwRKB8d1Q0knasZu5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
	b=Sn39w1Qms25cIEamWBy+aSuwMC95JSn10nJERqjoaLddr+7IfKIwTzt5FCjq3KXOgxLS
	 hfBoTtDHpzgnkzqAkwQw71RapuYwJiGvzvisOcl/OSecLp3bxCdwmyk553RDK4GPRMS35
	 gbz2tCzDAmruTGcwIN6xWnzgWap1a/mhIhMv5rfNQM+dRoa2EvDVQwA14D2PY6iyCWv7R
	 xZ0ZZcc41qJPBEENZmHhQKRQrMcF5mct5f6IuKNgHYDU2hXo+wR3dXSudLKpKf5tDoIo4
	 DnaVRQYOHxetYw2ojMxAaEDkNaQ62n+XFfGeCYSo7TuRAGWdsU6ZdVzjO5XhVHQ4iWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C59606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckEE3917479
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=; b=DtBpXbpfaxtdgFO1
	8Ru0Oo53uZXV+mTQe8ZvpMfMt6RZnVE6j2TF+UxUgfc7RSzwSRG8greuA+42lHYq
	BPTJGKIxumTxHV//z172f5Ys5rkjkc51CmLsW0Xrde6ROlHJPO1m56ExEql6lJRs
	i+3B3epBTYf+tttZYFkOAx9C6ESfgVYBfj8PTEQKctm9MMk2+wiLeDQ8f4sT291O
	r9pXIHdcmxQOkTujquhulG7QYNNLcKGSXQ12KOYpTaBUWDCwmBW3QsgMF7UCJrC4
	3nt9epZHS6xWGazV2bWxNnKwIEhOGdPcQ0OaD/WrP6gZ8kaFkMoEL3Ao31pDv1WH
	XTNM4Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrftu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1329671cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326827; x=1797931627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=V4+4xjsBZ8rXoLkZ/B7eFLpKWo7HUGBl2IFcfZrNBg/8hAUtEE4HBI0LaX9b6FK9Rw
         e76v1mhzf43OQP+nbYKIOr6YirWVFLzSAaL8ZdfkvuVVuJLEGYe+klYrvtOKFaox4Dxy
         YmfsXq0LSrBCnA+X3A8WGBquyxAGhZ2FCUJar/39jbD13Tw9/1yn4ULdeh9pMEbDmePb
         qlFxoZZGfnSe2/1Hd4j32Uo/yRHGyRXoDSWLix2J6h5lyMS6sp7S84IiUU2aP/jX7ZS6
         poeSi4SZNaNFrbZATJhTLQnVI4YGrtm29t3gMdso8e6mprAYqO/dBqa60F0fMeL25z4k
         4pHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326827; x=1797931627;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=StgdeFt7xbDQgKESZ2yyiOCcCuykHej1aFj9ylZmuIizteBSfYhkIUq5U/dTmdCMqx
         BLYtgt38Eik/WGNIDjhQ77UJynwTsRO0G75h39ItUX+k7fEeHlofvMvrPoE96v85Tsrg
         mn7WW90HOXYhQBo09BBNJVUxMlP+NMGRWxvLg4bqhecKcgGVUT2NpaqYRfS71oe12Gyc
         g4qyTLTYgRXJ03ZGpihpoWyy1Pj4Kg96x3bCb0oeWryJY3MByNARy+iN2rmCXfetUytl
         3xm259C00Spkod8RXA6D4L//0ni18mj7MUbTBxot9UO6ylb57nZ6hD5mW+lRvslKMUnQ
         a7nw==
X-Forwarded-Encrypted: i=1; AL+hErHKEDAK5gjLoKIHZW+45pu+4N/B5uQIBzn1rPsuQuWrluS1Pa145/AETIDNT8EMti4vkgt8DM1CsrAEW91J@vger.kernel.org
X-Gm-Message-State: APuU4Z+daMX2iJTbZZmkcD/sANAuVRVp6IKy8vP9AW9/nz4kshA6E7wr
	N6vTW4QJBulS5f2nIQR2nurliLgYNmII8EWKcFY1pxrJG/PopYmNVIulMgKN41tWiMOGX1Uz1ZM
	yCst7ZkfWQ1OQzz5nHC+nzOELbHezdWNxA7NpHq7NtOKUAwcpuckm4HRX7tsoZuCOQQDq
X-Gm-Gg: AZFdTZct2D8yhkQ9DRUqclitmCT00bsERUoF3b1QqPmEL3G1JEWNWbVIPJs03BzmzJi
	sS5mLcDxlr20cVVT/uuP1vxV9yE45Dpr1hmylI4QMfjGJXB1mbxx2eONx/beVLP88o8WieO6aY9
	bK2qcao8VbFmwCjyPu58OaEOZvoba/jucA1xin+nZXPrj0nA+xvLduqsC8rj9f2hHYcM0otBxB2
	5DUg1dCeDHhHe4Imr0O2av9baDdfFxeQXvq41b6OJDWlYEke+jBI6zIfnZbaAWG48LYJg6Ker6s
	kQjqZy2NvoZokG/+GOAC4A2u2GAN5cKNmnIlA4iw3O+yx9JZmGcHfyl6lI4T7M8fn7JkKtgJEEp
	lUNipt+Zg1eq2INAuiTeXN2i5JJbkniNjmblYNiMFsTQvOExRd7sfk8P/TmvpOdKhrvV9oF0=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218321cf.2.1797326826728;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218051cf.2.1797326826308;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm35863466b.69.2026.12.15.01.27.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:05 -0800 (PST)
Message-ID: <55bfc221-ec16-493f-81a8-645ef0eb402d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:00 +0100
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
Subject: Re: [PATCH 10/10] arm64: dts: qcom: sdm670-google: Enable fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NZ9ajVdh-d-4daMfXi8nN0yjlsmZCMNH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX+ok/Q0lFJYlb
 wbmUNA7vvlBnAcoCVwARXuMGwu6SscTAsRZ0v9LIH/8be3Q29WAaefRi9n2PtSOFovBDBaW4cEX
 GmmI67wRL/Hllql4BpcbWXntww+hZl0=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2107eb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=IhuqfWBl6p22UXEeayEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX4R7g6hdWlCzE
 GdFccHAs9yDcPEhuXvoAcT+a7SQ6dSPXR1t0mharPMBouBUKYMTdobzuCq9tTJ0y3E0T8Iw95V+
 IL41z3XwuCg8eKUY4kx362tYsKMPt+DUsVsh28otYwGSu0Cb9QS021EzPlSAstH2nyISA01lePB
 1jMgPSC5cOIHQXbvz2phXSbWmWXIickywC/8muOaROOLxSDsJnjUIWH6Vnb7nnBqSF5vUAZS7Ox
 tdGcCuL9hvI7viClOqEtwgvBk1kHimKcujB5ClGvZGBF2pJekF6cO3Nw7xjnxrqdBONpwLCHLDz
 gtbnNjnNXEFpXU24XyVb/XoXy4Km2c7rIn2M0yVI9UjyrteG5eMYZUwHCG+gSMLtroqxIKhSVGO
 sVozurYEQynK0G1N1qNOl8FHcUBr5eTteb6xCQQjg0goV7bxB5xcr90tmNEsIKLtM+06Vu6dht2
 XqyLjdRFDYHTtO5OnbQ==
X-Proofpoint-ORIG-GUID: NZ9ajVdh-d-4daMfXi8nN0yjlsmZCMNH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PM660 fuel gauge on Google Pixel 3a (sargo) and Pixel 3a XL
> (bonito) with their NTC thermistor coefficients, BATFET current-sensing
> configuration, per-board charge termination currents, and JEITA
> temperature ranges.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
