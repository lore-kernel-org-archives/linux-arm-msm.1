Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029620;
	b=TIsUkrHvw93bep3V13qb2zzYdPbbWeViCQf3NMp5VQmDgiVla1TgxRJx7WIuPa/4Dgmx
	 K2mm8j1cDgTNpksmMijo2oF9MK7YkjqwvaLOX9m+Fo17eHfOliqw3fD4ax2V3DbMROJMm
	 Eu2s3PSh0xNNduQb8f1KRy1gwRFMEAJW/9h0xzSupQCgXxrZcsTCttbR0JbD4Nne3y0XC
	 zJA35aEd4jX0TQoGYxaXvPKXxQppRaBmiRKDMHG/d0nB9Jexeh7S59sxY2pHHEcYSyf7L
	 SSPnQ5XfvKNaenNiyGtr61NKEthAI39fl/MllExnmZfKXFJljYEdyMyiQb2oB325klA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
	b=MrWp+UeFMGbe3ivTJHGRKfCIP/eSwHuckZBuLEFBhneamgFlPLGoO8AjS+RntmfqmNHc
	 vC432aKXx0fXU3W1MQW+SK1RnFV7bz3LymzKcm+PTvoPi6rlWWnxXlFq0pJVhN8JrgfxG
	 PDUYWiGF/bnuxAD6ibO3Hlrh5tMFV2tgV/coeb0W/UpbFMvhgQzvlz+wkK6UO5jyxSxPB
	 dHcgw4JJ6r1fecfumMd29/TIV4wKNL21amcU8btWJVwZvAKdTrSov07ajVZutSz1dTwZD
	 0StnEQ3ZGkw5qA4XxzE4ykfgKMv8m+w+a3IlQGq7GHucPVriaa/86SlCVarS4j1Oywg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsCkghx6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHtRXH0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11404606A331
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11404606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsCkghx6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHtRXH0t
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7DeMw265111
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=; b=NsCkghx6yXuImN+D
	mYkOPgjvulVOeAVnKOZEqW0hItLG7sQHvBtt2CJyPiL3xsPYVaKD2ZyNMsNmCNRF
	dh4WD6bDWp5eOrgowd4uxM/4UvXD+eaI+fnmq+dzOYFmH1ikxTiqSnj4uxqoS2+H
	Ki0k1X8GPVgoNv3hO/tcFCVdcqUWLFqrrsf/VId8zIW1c+psOxGC62/6D9IHZg+W
	GqW8Y4xWm9ECOMEyNhBqjwn2TK4E0vDC/1HZRAtRpYWZ3bsCpsLFi133dpL7Cwc2
	/Y1PexuAeOrBOptZG0EeyZ8PgFKzy2MXeB8E2WfD1lUNqtoo+1IPSuva7JGDs+Hh
	WYeeBA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgekr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94970ad532bso905104885a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029617; cv=none;
        d=google.com; s=arc-20260327;
        b=MnbMU/WtdRkdhPTicLTFOFSByUKvNCvsp7fHVML8s6r3G//SpEzDhJuzer8oQzppCb
         Mjen8uErfgBIR8gUHxM7A3NnIL+cex/Zm3UaMub/avpjYM1uCg2t3o9y54cYNaNh7zBw
         ao+l0yMro6IQFGuQX5LR//UdOmfkR7Kz3q5uM2wjJbPOqT2+28atYi5kHI72HW4XLhGx
         tY6omDzrw8P+IJmxF2gCmvdNC0RmCW18onokL2+1QlKV7h7NEH6NKTaoRDoOvzj+YOtx
         gmSmjWCKyeOQ3hqLthEP7UkqchuIBYDZIhQFuj5yMArHfAwlI5oSaPnGfchrhT/e3cXD
         0Gxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        fh=45cAQBIJ1jaWm9HJj6cmbfhcd9QTC7GQ3l3rbBLeuWE=;
        b=Wv2BaIyTWGigkBpCpdC6WBve36MCG4Q7oXUj6103lFkEDDCjd5l/ifef/N5PGlevs0
         kE49pyKL1wXbLes5SXymRgJ+okM6cKmS8IjMlfyRozT938zWN++5EdxEpaWQFYuIru5B
         3mJRBonAGS2WM5HD1bInFeEqe2qHEU+qdPwrybJ9HOG0+tWtIYLxDzCgiOfYnw9ipyLk
         rPiZWBBFzTAZDRK3dOYv02dmD9TAOs/raSshjR6jpN/5QirDZNWD3NOOtl1w9d329Aw+
         aF1s25EdULzqtM3u94P//LpvrptFR85wan+4vW+T/ux/BuHm++bDEi0t4KYaJIunMKr2
         eVCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029617; x=1796634417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        b=HHtRXH0tQaoQ7ErLQIpi9BEgmXvw9kYH/hNOMzofsabpn026RAU2eAFoF/wbgmSexk
         1tJLaUCbBpgH0rv0WCCoEk235RQ9QTEFKRN9WWf23HSPBj2htdHHnQZAAEFpusVElePD
         Zjfg9oM0xsi6Rq7s/UskWRUSEVq64Hh1zHIRF5ofFjDL/hWVCfdZckrbEwHSN2DE43zt
         Za+u42H9D1mMIsSWocCoOd97KhFpyV2Vv3WJ154kQwqVRMUU76s1GflBURGGui95p/r8
         K+HbOFC+4NXGPKorYgspLYhSGbI+z6tJCLIxp4hKfyAkRwnh64Wd0WvKnJ3LvX713dhy
         E8xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029617; x=1796634417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        b=xYJ92GmF39eXePbL0GMP3PGQPoVPlz9Snnz9afthbPOCxEkgkd7EUG0DA4Yg+V1j3W
         359VegGOhzE2tVX4yzwsigcOMToh3w00coleK1WojWcRkqZqnMHOWjKSYPKERacXYL8C
         asg56hOMFuQ5XRduo/uRlbZlGD8n8CFHRuGuct3GHPGfGFI/NiOLPCK19A2dc2DfYj+W
         5KF+GVdnlIPJjh8my8nV1KnO4U4mc+Y/rGqh8nZtEr7w3mjIEDyodCog2LLmijIm/yo3
         K4ohhKqIsTE+zGIKHhRaMnwyA74bkENwuyVSnst/uhASTN1uEURL2w5Gb2eQq0Csv+Fs
         u/eQ==
X-Forwarded-Encrypted: i=1; AL+hErHI618SSNZuQi015CRz93cme3Ef4reB1e8wDu+iiJDvpqs2J0gvZZQU2J2v/IGTpDD2kQV6px3vTbFTkZWH@vger.kernel.org
X-Gm-Message-State: APuU4Z+rc8ghZtI+F65s3h8XnZR6m64o4PAH7lkzwKjpO3OTjQPtD8OU
	tQF9Exkx5jhpuY76StGtTYpx4JNNqLm8myAbvoWq/e+FLCSjBf8FP6RA//YlrF7p4eJmMp1Lqre
	IZWJIvCva/6or0Vjg2c6yQrCwpydZVNileXKjxb9ijohgdZ36FyuQzS01hKhc1CXy9cykkvpB5M
	zpD3sme5TH0TSHzolBa7oeaj6vVQbMID1NRRPfHXgyL1c=
X-Gm-Gg: AZFdTZfBTcBFg/Dnb/oxOYukIvHIaG48p5KOM4HKJWeh+O4fOy+DrNobnjy2mTLYq6T
	u6X78TsjNnR2497pQaYF6uSwJEiWhP17Y26c401mRlf0mT9uQl6o/6FFuVAibaABDav8WVUyNCT
	fHcw1lxMwAWThrvabNsiMGwpdN6ZX3TIdldQ1JVYM9lxIAfrTQMEaytGMuNDi/ezs4YmLvizbnP
	+PIDZteL9WzSaB/MIQMCs7589gEqbDoWU2EtnAmhdRkcywKnF6Obn0+Kzq9Ewwjt4IHTZGuYRvx
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a0b4dba25mr2452267485a.11.1796029617159;
        Mon, 30 Nov 2026 01:06:57 -0800 (PST)
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id
 af79cd13be357-94a0b4dba25mr2452264185a.11.1796029616674; Mon, 30 Nov 2026
 01:06:56 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-x1e-camss-csi2-phy-dtsi-v8-0-2793b8e5138c@kernel.org> <20261127-x1e-camss-csi2-phy-dtsi-v8-1-2793b8e5138c@kernel.org>
In-Reply-To: <20261127-x1e-camss-csi2-phy-dtsi-v8-1-2793b8e5138c@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:06:45 +0100
X-Gm-Features: Aa3M54pgugCRi0M6adyfWJ7SSeic-X7DulQASaU7p5jsrWCIPYba_cGtk_xRMKo
Message-ID: <CAFEp6-1=VXwp3majSU9QAcwZMdb9qz7petTiVy1S9Fz-Jh6EUA@mail.gmail.com>
Subject: Re: [PATCH v8 01/10] arm64: dts: qcom: x1e80100: Add CCI definitions
To: bod@kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX8rpsDoxz9bJF
 qU6erPTLbCarpSZHVIAprDykphJlj4XORz62thwA99PvbM7feHlhkkjI17Vweml8CpvesY3WtQB
 70t0uDrUPCsCaI7JaADuPgKdemUcTTwA9Q1AorY5eVqn27MgQzViU71d5PRIp6X+ROHRHJp3/kC
 jHKKV7fzq84IZqUGhGMcqTZFS508O4VOn09FMN9M2FWTjQDaV+vqnNWDlz3jQiGHRvlzlMZoL0d
 7Ijj4QQHsJe6ZsgW108/VuMTXq4kiwq+lZihVL1KhFo7T/EofT9YjDbCiZngpI9qUhZhLOMXbjv
 PZMJG8IJ7i0Ke4PPHyOdoevBomJ1UNeKC9j+de1gODFtonbgzswCpK2ywiwUjaidtc/uhpd7WuY
 f81Z8Q35gUo/JjWIuMFnne46RwUeHhOmJgAB2r1LPX21Nfe0c17B/phryXAyimlv/BvyF3xXf/k
 MqSYHSwYwGBGRVpc5fw==
X-Proofpoint-ORIG-GUID: 0xR9Dju2QoKq2ksMVuCJR98oBhWrknrf
X-Proofpoint-GUID: 0xR9Dju2QoKq2ksMVuCJR98oBhWrknrf
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d3cb2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=Bx0lL7UsNISbB2kDjBIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfXw8DCZUqwSf7q
 tCSxD1Plyvy2A6KQD2uYgu9PqYuPINkv2nkpCzkraaIDS9K4yIUGjvSfrXXraEx9CTt9G2NDOny
 pupgVh9H/00vo+dHj8ZcwCoE1nSgYao=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300036

On Fri, Nov 27, 2026 at 3:27=E2=80=AFPM <bod@kernel.org> wrote:
>
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>
> Add in two CCI buses.
>
> One bus has two CCI bus master pinouts:
> cci_i2c_sda0 =3D gpio101
> cci_i2c_scl0 =3D gpio102
>
> cci_i2c_sda1 =3D gpio103
> cci_i2c_scl1 =3D gpio104
>
> The second bus has two CCI bus master pinouts:
> cci_i2c_sda2 =3D gpio105
> cci_i2c_scl2 =3D gpio106
>
> aon_cci_i2c_sda3 =3D gpio235
> aon_cci_i2c_scl3 =3D gpio236
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi | 150 ++++++++++++++++++++++++++++++=
++++++
>  1 file changed, 150 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 443c1a5c212d9..08ec53d01b802 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -5548,6 +5548,84 @@ videocc: clock-controller@aaf0000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac15000 {
> +                       compatible =3D "qcom,x1e80100-cci", "qcom,msm8996=
-cci";
> +                       reg =3D <0 0x0ac15000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +                       pinctrl-0 =3D <&cci0_default>;
> +                       pinctrl-1 =3D <&cci0_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci0_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci0_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
> +               cci1: cci@ac16000 {
> +                       compatible =3D "qcom,x1e80100-cci", "qcom,msm8996=
-cci";
> +                       reg =3D <0 0x0ac16000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +                       pinctrl-0 =3D <&cci1_default>;
> +                       pinctrl-1 =3D <&cci1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci1_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci1_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
>                 camcc: clock-controller@ade0000 {
>                         compatible =3D "qcom,x1e80100-camcc";
>                         reg =3D <0x0 0x0ade0000 0x0 0x20000>;
> @@ -6145,6 +6223,78 @@ tlmm: pinctrl@f100000 {
>                         gpio-ranges =3D <&tlmm 0 0 239>;
>                         wakeup-parent =3D <&pdc>;
>
> +                       cci0_default: cci0-default-state {
> +                               cci0_i2c0_default: cci0-i2c0-default-pins=
 {
> +                                       /* cci_i2c_sda0, cci_i2c_scl0 */
> +                                       pins =3D "gpio101", "gpio102";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;

It is preferable not to use internal I2C pull-ups. The board/design is
expected to provide the appropriate external pull-up resistors.

> +                               };
> +
> +                               cci0_i2c1_default: cci0-i2c1-default-pins=
 {
> +                                       /* cci_i2c_sda1, cci_i2c_scl1 */
> +                                       pins =3D "gpio103", "gpio104";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +                       };
> +
> +                       cci0_sleep: cci0-sleep-state {
> +                               cci0_i2c0_sleep: cci0-i2c0-sleep-pins {
> +                                       /* cci_i2c_sda0, cci_i2c_scl0 */
> +                                       pins =3D "gpio101", "gpio102";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +
> +                               cci0_i2c1_sleep: cci0-i2c1-sleep-pins {
> +                                       /* cci_i2c_sda1, cci_i2c_scl1 */
> +                                       pins =3D "gpio103", "gpio104";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +                       };
> +
> +                       cci1_default: cci1-default-state {
> +                               cci1_i2c0_default: cci1-i2c0-default-pins=
 {
> +                                       /* cci_i2c_sda2, cci_i2c_scl2 */
> +                                       pins =3D "gpio105", "gpio106";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +
> +                               cci1_i2c1_default: cci1-i2c1-default-pins=
 {
> +                                       /* aon_cci_i2c_sda3, aon_cci_i2c_=
scl3 */
> +                                       pins =3D "gpio235", "gpio236";
> +                                       function =3D "aon_cci";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +                       };
> +
> +                       cci1_sleep: cci1-sleep-state {
> +                               cci1_i2c0_sleep: cci1-i2c0-sleep-pins {
> +                                       /* cci_i2c_sda2, cci_i2c_scl2 */
> +                                       pins =3D "gpio105", "gpio106";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +
> +                               cci1_i2c1_sleep: cci1-i2c1-sleep-pins {
> +                                       /* aon_cci_i2c_sda3, aon_cci_i2c_=
scl3 */
> +                                       pins =3D "gpio235", "gpio236";
> +                                       function =3D "aon_cci";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +                       };
> +
>                         edp0_hpd_default: edp0-hpd-default-state {
>                                 pins =3D "gpio119";
>                                 function =3D "edp0_hot";
>
> --
> 2.55.0
>
