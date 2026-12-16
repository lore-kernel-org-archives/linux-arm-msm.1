Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418598;
	b=3N+pLMp5NtCf2RPOSGbuKi0iCbjjP7/CyWg/n0a4Il0VRaZ5ECJTG+OkAL5YOoyxmodj
	 QsqCydJugZ2b08u/f1n/eHIiW5tnPdHY8z6f47ZwkKDu58fvrDho9/eD9wPZEikoZ63Hn
	 xQWfkb3lhyyL4tf65RGIg9KvQtnp64bBfGEjpLwWgjlIHy0M5PrzgaGk6yOu0SRxWkuWt
	 fBDlR2gx0vsTYlK4BqdxoToHgOLGGECiBvnVUEOToky+vlW/1ibpnubRJQ7d2O5og5ins
	 RWVSLM2ha0zsLFY6nztDw/qBjerGPAJhcnhjAg73rZkLan80JRFIiZ2sodmAZ3Hc4Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418598;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
	b=vOWHRqyAQ6tCV3D37lbwV1KdnurZQQR/Z1VSfxa9rLDMbS9ygiFhJbUgBzRlOiIFY7NB
	 j0eKH4ilC7Zd+Ca/3Mewd+oM7vT2NYQ/TrogACGcgU7g/794w+7dnRMCzWCNbVcEIoWfh
	 NXE/Tn46+H2GoMBFKw+Ph9FlgbEUeGePLlLoL9uEka4ecvs3V+/i9BTx1buMhM1Gf/DSb
	 Be4ISaJO003LJ7wi/jdGpx1FV+tD9ZV3psNmCxBrj4zviuuO8TooOBEG+FS2zxUXOLWBD
	 R3MA7Bh0hY7jykHgniW9mLUgL6QtUG19/HNYBMWqZ3SqKptxyEAJB+3GKMwz7gWpIlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1iGpUSt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dt2v91r6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2CE606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2CE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1iGpUSt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dt2v91r6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBji1861048
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=; b=E1iGpUStuVZ6FmuK
	ZzDE3vIhmI6ZzUzLO5fUUnhN4icD/nhTvV5lGJRAAeSbaa/o5kmz/fP1sbmbWwBe
	AD6Kc6vtmIn/pY7W4+5LJ58ZpxpwTjRX/J9PlJWWA0vMXI9bFbYmqsk+3L6QxsED
	7EOBHA9eZEN1dqkfNd+bUH+LszFQSdGS/ZaU6UNqed/Ri0NarWrDgBSXX5PghfP0
	TP2KFdlAY1h8qeLmW67GsfwZHSF4G+B0FFGxOVdfZAgcs0AT6Lt+LU6NbGzjnBHg
	Df7JP3kJGJowBhgBmvR9VCfEbpWQ9S2+A9W/gsTvLHg7emRmTpAlcjnm2/LwdL+h
	G3j20w==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53cq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e798e36558so1353774b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418595; x=1798023395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
        b=Dt2v91r6p+Kvbt8TMf5r/Mfqv2BU8XSQOHXjuw6vUKtbeb64vwmlJn2woOndICFqa6
         yQdmOK1dIW7kmAc3oaDkRo2b3KMHTFpR+asIbPOW2j2c3cbc8D/GOXMe72GiKU1H8+1e
         8QbzllWVx2EF0Umloi9VnzIQCqrz8+mRgIbesg33nOMw7ZQHnOK8mPQpi/Hu6zRAWKhO
         mvuyHxpp1MRc3lB+t3WkZgkvfK2FEpdudoF7SS6CtIIc+SbDtlFSfXzY9zBWZaVZ4mu3
         o7xSzfO3u/oaoJdWxdew85u+ekzXLUK+179nLOvRIudsP0RQK4oqu8dbPGrmNboRr3cf
         PPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418595; x=1798023395;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
        b=M1mXQk0sfotOY/N2k+x3nn7LDHGoVTND+JxqjEu6S1Ap5McCbAO0IemrJWRqe1eK+k
         KJ5edQ96Tw2VFiMWebrARcC78nJ1wST6DKWmI48p7Oo2bsdIe74RRn9w9irV+CAPMR7d
         AIQnSy9gC0KLkbV1d5/TuGp5X9t18LbV2UvTC+9BX/+2+9O7neJ2eqUze+nZr+7MWtYg
         y41syAaZXcM/u8QYD0x16cQ9ZjUSj8AwprNPTItiPVtLC5u7ZbM1glfQza8xwZh+VVjh
         uJ5Rz76CRJ0peNjg4HX2vt17SxypDu/heOUaZcXJiBggkjiQUIkvJcAadSrqm/GAhS/Y
         uE6A==
X-Gm-Message-State: AB4q+uFeQ1Q+OlryCVr5DeqFJP7O7gRuz8QrXuGoyMP8d5B/RnwJHFEA
	wPzbSiFLlqHmrVvCt91rbZNGrnQdcVJPT1DxCJUH/Ho2p/tyojB1bTXWiztLbmz5r6ffSV8D19Y
	eTF89vpEAFE8EOLj0IEdh7QGCMBSw6KRQwGoIGL2gji72qXpwptjqmm0U16nl+UApgXta
X-Gm-Gg: AZFdTZfxnSWQJHwa5wQCigXwCqB1ZMyCEmaVtYCK9gmrGZqM2D9mTGm9tesNw9cw/jL
	HmU9C451zrAZt9IbysbSHzhj6BDVuhgHGzpY/lAa83QPT2TisAflKhXsX7ONe8u8LUH8ikr76mN
	z80/9mXulEni7l+z8cda1JfxtqDCO+fj2Qil0TvHKyq0iHVVD/M0yXTw6D10++87Fr60cUFXGa5
	bU2eNO0KUQHOSZ18Y7V41YVaYsZmlFxR+PurRcdtnmnusRFSU7HJA4Kz3uriOofo/M+calgFk0o
	vOU2GsAapOYpE53VtsFOAq0c7RuQmZbWult73sWwCRlZFS2yj6sV90Fz7fEdQKhDQIjVKYCYlt1
	g/pE87HU9+PQ5xnrqht0vhylthcr8xAGvvP5P+jZFqXUOF3AwF/6N7InrkHcuGtifV2RHzHDhmN
	9NdxEZEAwX5JA9SGVQdiP3UVpOOiynubN3rs+mr5x3TWduCxnQKIS7NbRIbGPUPLEJRNxFY13Bx
	ZbO
X-Received: by 2002:a05:6a00:909f:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f0a287f6dfmr1162662b3a.32.1797418595309;
        Wed, 16 Dec 2026 02:56:35 -0800 (PST)
X-Received: by 2002:a05:6a00:909f:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f0a287f6dfmr1162654b3a.32.1797418594811;
        Wed, 16 Dec 2026 02:56:34 -0800 (PST)
Received: from [10.79.117.70] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4766638b3a.53.2026.12.16.02.56.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:56:34 -0800 (PST)
Message-ID: <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:26:29 +0530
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride
 board support
To: Ninad Naik <ninad.naik@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5lc5Q1BzST1LpAZApJaLpKJOt9eqxk_O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX5aNHzn8ccZFf
 vWmyR/qt0hJZfE/kW/GSUIfTuWCXpPVZ5gyBoB9jUG1BGvXyI2cV7rupozCW8tatCciELRxkU7G
 clQxAz2NHx+4NS9gIzHEQruz62/uRuQ=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b226e64 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=-bEA4yYpntUSsZkInmYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXwUMBKWpu2B0X
 hZ/rV++To7eqnhFiY1P6eO7CnLaPZVRh9aTQ6zmpFbrP3jjrC9GfGQIi0A0wkvvWQX+DV+zRrd4
 4GcH6Vkvkxy9mLmAb4GbzeUq7C2KN1a9/woeYsvBH7/j6Q0KoKhx43EsjdCWLceQbsK2X85dFYv
 TbKIrLlssth0S86tWziohtSfbMZ3q84hpGm3x/+Q83bklf65gkqD05zmakBvJtBv31bppnuc+gx
 GhuGrS5iO8r2Vl5yxPLwgq3r5i4Pebo3ydtbmP/UayZ/7lC81/4iuC4PED3Rp63l7SE+BLEPeUa
 mpqDp6LAwLkR1CUc1O3xngh9rmoS5a1MGLLx5uEseFIWJmErLxqnppYopXhgPupBDl4FGZlk7mQ
 Y7CYV09tzIjaQT6m4FBYRLvb/WzmIdyZuQ/rKixOJThUbKPpkOZ3bmNSRZuaMZFwhk2tea09RU2
 K0BU4HqB6hkyJTRC3Qg==
X-Proofpoint-ORIG-GUID: 5lc5Q1BzST1LpAZApJaLpKJOt9eqxk_O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/16/2026 1:19 PM, Ninad Naik wrote:
> Add initial device tree support for the Monaco SA7255P Ride board. Enable
> UFS storage, UART7 as the serial console, I2C, SPI and UART interfaces,
> thermal zones for PMM8654AU sensors, and SCMI protocol nodes.
> 
> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                |   1 +
>  arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts | 223 +++++++++++++++++++++++
>  2 files changed, 224 insertions(+)
> 

[...]

> +&gpll0_board_clk {
> +	clock-frequency = <300000000>;
> +};
> +
> +&i2c15 {
> +	clock-frequency = <400000>;
> +
> +	status = "okay";
> +};
> +
> +&qupv3_id_0 {
> +	status = "okay";
> +};
> +
> +&qupv3_id_1 {
> +	status = "okay";
> +};
> +
> +&scmi3 {
> +	status = "okay";
> +};
> +
> +&scmi9 {
> +	status = "okay";
> +};
> +
> +&scmi10 {
> +	status = "okay";
> +};
> +
> +&scmi11 {
> +	status = "okay";
> +};
> +
> +&scmi15 {
> +	status = "okay";
> +};
> +
> +&scmi23 {
> +	status = "okay";
> +};
> +
> +&spi10 {
> +	status = "okay";
> +};
> +
> +&uart2 {
> +	status = "okay";
> +};
> +
> +&uart7 {
> +	status = "okay";
> +};
> +
> +&uart12 {
> +	status = "okay";
> +};
> +
> +&ufs_mem_hc {
> +	status = "okay";
> +};
> 

Most of these nodes don't have the status as disabled in the dtsi, this
makes status="okay" redundant since it's "okay" by default.
Please update the list accordingly

