Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806655;
	b=Ua/eW9i8BpdghTUxigESRTLYFcZOzOYdJWmQZ05+BMDaLSXbmb9VizvhCDwuW/uEXhjM
	 KZ8XXFkHBFRyIYZorilYGUs72gPfzX3zSJ0Oo+67M9GfRmtSn7A7qe8TIn0lnUvb+Tit+
	 s6ziZfaUu6F49LCiNACfEkvIWTZEEo5RBv/TZHkN2wgJNMi+vEJ7J7YBoAZcsZD7uiStN
	 A9sYXVhRsohcWpdFoih4PcpiwQTKkmpiwuPismswfnaEUM0s2rByxC4Nd5wM2eITkWGQI
	 LDklQQcVBcJ3w9dwgWTBbs/60POkT01zAvuUvL+XN7eb8EJTQm5K3V8UxHSP1/Vt0Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
	b=5c7ln0yG5K7l3IcLGjMg9i39bWt8n1BMphWIG1Z6cFZwPPbT/cwm8HuZnOF1AWyJ4gHz
	 ihZICE8YYj9G+0qKMqmjCpXM7UdXGR4JJV/cGl5F4KlsZjizwFfocUx4FR3wo7zoq74JP
	 7wHlQbO+M1ZpcqP1B9FjKeCeZR+bszgX20C7GEw/1m0g+xtNnsv5iIExF6X0NEzCQaL/l
	 JyOIEi/13yOY+lkpYZm218eszXf151ak4ZiCVO3YX0naSkMO6PwONQJgKr/kyyMYDzss8
	 nJSBTWZnqlybVhYIJyGQ+HFL/MZpBzTtdz/dmfPxcS++imyTxaSk261c6I74ZiQrSmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6u7g2pC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Igv1LtMY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DCA606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DCA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6u7g2pC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Igv1LtMY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aYt2709076
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Dq2yCYfQaq4XiJ2dLNYnMgGM
	4wjznDx8Lo2P8c+68h0=; b=K6u7g2pCWKawdDPFbYta4Phacl5DvJAmmIVEtZHu
	wdGOasGFa0yLM/K1FeymzK0h7B72KZP01x7DXkljkX8BeZLZ7hhkQdlAO6ItFap7
	M4a15T0GASK5FZmGC/5sXdAMoD6B8SnR3x9/Vkcbo4HV8tf23CiiS7iFxt2bjSDK
	xD3tfwHQEgNPMXASNl8/XeLhRro1s/dV4jf059pjKcqlnyKONXG2k33f9pifm6Cz
	OIu6+KF3+Ze0YaSlnTl5zOCpHblZyTc858I78nov6ierk9MEiGMAy6F07Zl10rU7
	4ttHaIeezP4lq+LSE5sWauF5Qggp0vomVaTn8S7RRh3IPw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92gkw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:57:33 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18ce399f7so122225b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806652; x=1797411452; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
        b=Igv1LtMY3QAvaOtYDyl0gxI+utkXJImxTkGlIpXiSLgAqh8QtebzA820n/R4AusvvF
         okxMNgmvp2Gux6Zsy1amImSSdTBKhEFAN9wj9fYIcVK/icggTCssIdbhWwO1lSTxeIX2
         jLm7ZIbvfkoF6FmatPCpSNEUXRMnlIBbD/Rz60f0K2qEbsaUAZVrUb0CRHo8Xzs/Aq8i
         +DN0xKCc2WMhKes8qsPjoISlunemaSeonuUfOP6BfSrZ1NFfZditcI8emVkd5ZZ8QAAl
         5RWGNWyCA5CeJmSUXc83GxbKKcA5qAftrsnUKDTZ4CSzemF4WymkreYR9ov89H0bQwdS
         SSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806652; x=1797411452;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
        b=W16FS/s++Nt8rZZGen8s0Ej/Xmgodcu2On5faSMnQGK5Fp4Dn5TzC+RS0Ur8ryf5ff
         zv1tqnaZCg8VfhkEAtcFjsIPY0j0WhH3qdeZ38HStNnAGDdS5DhRk5bhs4OE31WE0Kuw
         fsWVZgoqPpsHmB09Fhm9fjdAOG13YMJyhj+P3+7aWbRRzB7o4RLNtXPh0SiI/6D1atiF
         MLkDBB7CgxcrbAX7VU8JaCClrg2wzA4osQFhOmuHN6aprpuMDBuwrcrMo5MqBFYBq3HJ
         M74Ldvr5NnlTRKZ3tYo7yiq96zIpLi84icahDzKfVlWvMdIcC7nvcjTzdyW50PYeiGAL
         l5Ww==
X-Forwarded-Encrypted: i=1; AL+hErEUmLZeGPnQTAhB6rKG3f/KI0wODax1ZGv7be1XQk/WY2/zX27h74fxJzoUqUhlbIpsBUQPMI8tlcxvrXEs@vger.kernel.org
X-Gm-Message-State: AB4q+uEzbGRcJEptz6e4RyVKME/E74BL/ukbpnjDUhsfnYihSrkoC/9X
	oYdv7MGYtGO4D6Cfzfiv0LnGV1McvytZe6rN1cKWcovfnPBsILYIJ4fteDkWtxMOYIScoORPhKz
	rOCsJ+JDA+esr0g/1E76MuA72e13Mw417nwl46+xXgDHk/uszASaexJWvttSA/kyUhIB3
X-Gm-Gg: AZFdTZf1JX8j7FeWM5x+QxnbawaP8p0XUpSQO1pccYCkCpqLeYenOYkxf+I/4+Wy1/u
	keDFRBRizwSebFBhArU9s4Z+yeWWy9cpaQRFikN1RiB+xwpbd31uAr36qb/ZuVDZ3Tkk89VQuf4
	cTWnyCPlPHofpR44ColbjC1AsVebXb9a+Dq4fyNdhRj8nAS5N2Z6hr5vSyx45TOp4cMKRIsQZLe
	387DUTaK7iHI59wyDOPX5drmCVbpFnCfLZ/Sstwa+utgSFX1pAa/3H0NRviYSjKrmkteZpVY04m
	AlABf3jqBPYr6MI5tbj/MVmXhRDwoTQwVmDfWhY8hC/FoUJDHWfKmU6EwWaHX2AehNKeV2okNHA
	9SLiUOvWqw2izd4sZUP58TZH84oxcmJApUljpAD47hfg6fu6cdmF0ZGf6zZZZ2sU+9oMMBNAVcK
	wVn2RNxNBt+vi4kYCUNUT+pxvja0AWrmqTu9e0oeYsM5YTzC80zuCbAlzXNArBr976kqmObThDF
	JrePEgZH7/WBUS+KwoZlGhX+K8=
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr1486895a91.1.1796806652570;
        Wed, 09 Dec 2026 00:57:32 -0800 (PST)
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr1486859a91.1.1796806652122;
        Wed, 09 Dec 2026 00:57:32 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b882891d32sm1255848a91.1.2026.12.09.00.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:57:31 -0800 (PST)
Date: Wed, 9 Dec 2026 14:27:24 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK
 board
Message-ID: <axkX9BGO93WYlIag@hu-vishsain-blr.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
 <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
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
In-Reply-To: <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1917fd cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=_V-EUoJA3_w75XqE080A:9 a=CjuIK1q_8ugA:10
 a=IoOABgeZipijB_acs4fv:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX8mSEB4og8RFd
 CFb1gpjRipzCowWkA6vGss2lHthzWzKpDJxwPeY4VfhhldxnpkuXa8wANikZ54KHyPdAhr1lgg4
 Av9w/aZriHE56zaJ3oGfLL3EqW9tUC0BDDxgPaj9Sgp1Krn/G5oyQvFg6MzuUzTFsruG6+N3Gnx
 A6Y35Gjw2PdLvBNmXj6kUF55NP6X47/kWo/FVCeFyFlosoCigqq1zLWqIEiI/4PEVl749TpLf4W
 7jHRht4CdkW6f5Y8Wbu0iGxBFlOkIFm7zR3ElHS/AeC1dQgPJkgkAmdqGv7XCCY+Y9E6XnbqBXd
 g8Z4ujeylG/8MXKHYakR0QfsRWSQdMUO8s7bObxyE8X8XqmR57Z3oNjox3+gEkEkEQ1/3EWX5PL
 QjN3wSJ+VYdoijT63RjBrmV62jImmNMEUyZZDpQWLeSXj1/76bLGy4S3TnhVW6bG8ZVm8D9vULH
 Wd4E6Gbucua0HivGggg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXxvp9fujubbeA
 B4I55DSlFCL5L5QQ/kD7AgIflMnGoAQYzX2pnZpHsAINcBYwlAPZfe0k4L9IeI+xYO9Sdj3BB4D
 3W/eT6NBYFxkzukYfP/XK45LM0khj/g=
X-Proofpoint-ORIG-GUID: 2r1bTTkVw1o7yQi3WQrNwm_gMmJ-Zb69
X-Proofpoint-GUID: 2r1bTTkVw1o7yQi3WQrNwm_gMmJ-Zb69
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

On Mon, Nov 30, 2026 at 12:36:54PM +0100, Konrad Dybcio wrote:
> On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> > Add the device tree for the LeMans Draco EVK platform which combines
> > the LeMans Draco EVK SoM and Draco carrier board.
> > 
> > This device tree adds board-specific peripheral configuration on top
> > of the SoM, including:
> > 
> > - I2C GPIO expanders (TCA6416/PCA9534) on i2c2 and i2c18
> > - EEPROM with MAC address nvmem layout on i2c18
> > - Native DisplayPort output (DP0-DP3)
> > - Dual Ethernet (ethernet0/ethernet1) with HSGMII PHY over SerDes
> > - ST33HTPM TPM over SPI16
> > - AMC6821 fan controller on i2c4
> > - PCIe0 (connects to NTN3 switch) and PCIe1 (routable to x4 slot
> >   or M.2 M-key depending on dip switch configuration)
> > - M.2 E-key connectivity slot with always-on 3.3V supply, PCIe and
> >   UART graph connections for Wi-Fi/BT via pwrseq-pcie-m2
> > - Audio playback and capture via max98091 codec (Tertiary MI2S) and
> >   VA macro for DMIC capture
> 
> Sashiko has a number of valid concerns
> 
> https://sashiko.dev/#/patchset/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883%40oss.qualcomm.com
> 
> On top of  that:
> 
> [...]
> 
> > +&tlmm {
> > +
> > +	dp2_hot_plug_det: dp2-hot-plug-det-state {
> 
> nit: stray line above
stray line after tlmm node will be removed in next revision. 
> > +		pins = "gpio104";
> > +		function = "edp2_hot";
> > +		bias-disable;
> > +	};
> > +
> > +	dp3_hot_plug_det: dp3-hot-plug-det-state {
> > +		pins = "gpio103";
> 
> Please re-sort the TLMM subnodes by their pin index
TLMM subnodes order will be corrected in next revision.
> Konrad
