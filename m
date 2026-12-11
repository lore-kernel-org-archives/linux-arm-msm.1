Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981956;
	b=fcS6xQ/g10EK2eEE9/O2wibrciZWMmc5ABzLR7kWusW+PzQWWsomJMLrC+p2D+SECkrM
	 4mzWCKP6IRiC+0AOWCr31GZGzfLUvVopQhEmiQZL5oxmVAUgojI7eUoEkAnA+W1QgWWmu
	 +AE7Ie7WAyHQqTP6LtyuzumGLKEqbJ2Kg24f/cpknMAWeCGg7jt7oXSvdU7+zVpl4zS5y
	 a6ZQJIu14brYiCnRogK2PDYkYPm1sAUxpYMJrlZmev6dgrHojpgRQLlTzckKgQUHxMHnx
	 THeM7usOHI18S+A50QRfX5klFDvgpzU4/emaEhEp+cfz17od4+00J2cRqgPiEa8VdAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=;
	b=0SYaC1f+F8NaznT1G43fqSqsnPncFDcLFytDl2oL8hAPylnnr8yDXFnBxQkKlckM2hxw
	 sUbyrDPNDdgyMX1YBHdOdYZtNoKFQ8vw2iQrHDoNb1G/0QWJTMEVdqzMrv65jl2OzISjO
	 kV7sj/7w1B5rqRsHN7TWfTcdnjfyCXJAEKby3lVCcthdlbfekpjtGYBVgHDsv3ZK3HeGQ
	 mqxx7W8qJRGC8AT7RXb/D6Bb4yfHZ6uYywd34mQVFr6VkR/8APpNq2ATfd57uDflzs0EZ
	 ubNJA7VtMIzLISoyfwAzZ5NKPhvXfVCwNPvPQa8H1WZOWuaorRt+Rnia9zQ1FYjyDow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ly491hvJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCRiOiL2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE49606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE49606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ly491hvJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCRiOiL2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGkg3882448
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:39:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=; b=Ly491hvJeO/0rcOt
	K0GM22XlFyaGoCgZ9/H68P7Y/CYz+Ys8MWwFYQfaKvMwmVnZELucbeSBr5kFlcdE
	HocaV3SDgXCOinu3BjhWr4FE7qz+K2dCO+b5wrons4yN3gQriHa+4dxctboMLq3h
	Gd+rHF1tqIx0U4ycJjpz2IhFMFw4ODlyaiLzbrNOo9W26LzN25o+We7hWBDmptJm
	Xj/qN//HeUZpHQyv8W71RKV4GvfYjXJDiUPhhL0kQ4Ix/ORSSbxlEyhlO15FNg8T
	axWyVW4s5BJ6RWAFtvF0vR2lzv6TJAJsfcwqqEU+HKuHjlEAFGBflXrh096c/BJX
	xSrWJQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0qgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:39:14 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921db6a09fdso776726d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981954; x=1797586754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=;
        b=kCRiOiL2hasXEKTYEOezXlNWz3XWnOZ5Jv6IU1TlseMTCugNrKZEJ7dQwF7gI/OKLc
         Ow2P3K0cr+qCgPxcG9levU2C/4RE5UbdPuxfjEiy6qzLtQtSTfkaxFgyDsiL0SMbXEFK
         tO8cxwOE7PezvSjKDRKg/jlngBieRM4g8f+fj/rld5utwFFLxjvZEP3qmi/+amogjSo1
         HBRBoavfQq7YHypSubtd4vXkCdQa4H1CNd9Vp9De13VCGrY3+uWjFXWukHMlx2eXnqqT
         LoY0IkuZic57Raop5NKW6tkj6qaAKtms2JmLSGHERBt+ALzXkntsv903xhBGupiW8vTb
         B1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981954; x=1797586754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=;
        b=peSd4Grs4dZINGIcNJLunr/08FNCvrf1CTovHJJ9wtf/63tjhCzhVZsy/mWF8muDY7
         P0IcrvcNZmay1s0ZEdeD/fJHgV+OInEQSRnW26NPxT/AzrOxK07jYR/2I/xzFrpJlHPX
         BHjmAKTw71075nW4zcs/iwF6DeYikduMTcdJLjdq24IdzJp7Ehnx3Y56RdaBK4bGlcPV
         uwEXy0qKFXO50HRZnMBIzYmjtcqmB9FFbqJ4HWaCv7N07OOzdfarWxGy6+bflYN5O9pa
         4B9tESlLPFsMGplewdRYDGNSx7SMFvcODZ/tEeSl3ih9znlnh7XEu9u5RPBbTFHWcYg/
         t/0g==
X-Gm-Message-State: APuU4Z+weAIAy0dkFdSX6+o8o7HamvSUuVaYj4J/GOrY0k8F720Pgjyr
	wQ38jU67XwdHforvpWHktmjUG3BY7vMynPsGADVuBsiFfP1LLM+BPS+VcRplEQo8ZBhCOPXn/DC
	/jB8FH6EzG+GJeuRMAdPAF9ETYx/EBsCiy4/G0kt8UjIy+/x1GYBJxIZ58yU92kZ/Eol4
X-Gm-Gg: AZFdTZdpfA+2budK13h/wTcSvmewE5IBtJq5oyVoUNg3CekAadp1J7bad3CvZbTpI96
	q2gDtAfFMwh/foiRhlB3xRW/R6svUjjIw/f2ETyf/oBn7aPabVH4V/Tb1iRN+z8IJ3BeLWIBxWz
	qrfRqqvI0tSAlkIlJ27EzNe7HScvBf7NU4uFfFT2xTV9HCb/IfGV3M8W2Jf2LvnD1D3iE6bxDlI
	fs6WNX/jl4G1iEkvlBlCwuYg2z+J9vLBdLDDXIulzwf4+R5hTPrKDaCvD+3TI70wD3aaCxqPdms
	hOC4SoXFxahq0ofwXn47v2jcKVFyDx1/vBGDI6I1dE4B/u7mRb5CFgy7oWXfcPPfqOnCGqcNL3E
	TSWtBnCsJlKPXfMqpymjtG2U7tUJ+i0MnZFXxHsJeFxP7jdTWU1+u0kZvoUBDjKKgtCzHOWI=
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr39698506d6.5.1796981953633;
        Fri, 11 Dec 2026 01:39:13 -0800 (PST)
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr39698156d6.5.1796981953044;
        Fri, 11 Dec 2026 01:39:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm61428666b.23.2026.12.11.01.39.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:39:12 -0800 (PST)
Message-ID: <eb3c532e-5bf9-4ffb-8e5d-23851d99634d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:39:09 +0100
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
Subject: Re: [PATCH 2/2] phy: qcom: qusb2: Add charger detection support
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com>
 <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kljTduvFLztSgNBvgJWF8elX4W4j0tyc
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bc4c2 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=0lLEtS3XOcGf69DSImgA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX7Ypf0ur0c2tz
 wdECgC+wFnpumeMPH11ctuMyunxJ0oVVCVEx8t5ZEIiCBaEZGYJYEJocoMVsRJ4c9haLMNblnSG
 NCpfveklOT5abQEj1K1n5qAI0v9JEefwf6/vhLqMRfv7d6zvwBB2vQ0808kyQ25/pyW6BnmpYWT
 K4NENaZOtyDGpRaxs8ZnF8Qq29nY01wXy+vQqnbeGRcJp6WiammE5GKeW/L3DB5EYl9vpAv4/35
 BGctUgwj4HwLDVP/rjcg8QYd9apFB7ANjq5ykMontTYTRXZ1FvHMDgn8+XwSfW/3iuwvO8oVmtB
 x2Ny8g0jcJoizx1tk9BejTtBxTyjjrmIma5WlMuteWGil4FXpA+M2d3iQAbuSnB1DqUAhVO7Vek
 cTjH/igvGo9o8FOaIFWW4EDRSoBIjR5FUGo8mI4d5VOTGPHNnjmpEDaYcYwZXXrGbG8F/vY5izY
 0MZe0drV1VzOU2SdhJA==
X-Proofpoint-ORIG-GUID: kljTduvFLztSgNBvgJWF8elX4W4j0tyc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX8Szddd7lN4uU
 A1xBp1qqiMXfDoL+2tIoeckrmr8f5RHKyj5QFr2ZiTQIllBwAS8hgqY8LUKT3g3JPGLUgnlWchs
 hRtoWlb/c7dPmsB5WaJgZmBOq3FSI8U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110038

On 11/11/26 6:31 PM, Krishna Kurapati wrote:
> QUSB2 Phy is capable of performing BC.1.2 Charger detection by controlling
> the dp/dm lines. On platforms where the PMIC isn't capable of performing
> charger detection, the responsibility is delegated to the phy.
> 
> On Shikra CQM/CQS platforms, the PM4125 relies on QUSB2 Phy to perform
> charger detection. As part of this, the following changes are being done:
> 
> a) Refactor phy enable/disable calls to control regulators and clocks.

This should be a separate commit

[...]

> +/*
> + * Different circuit blocks are enabled on DP and DM lines as part
> + * of different phases of charger detection. Then the state of
> + * DP and DM lines are monitored to identify different type of
> + * chargers.
> + * These circuit blocks can be enabled with the configuration of
> + * the QUICKCHARGE1 and QUICKCHARGE2 registers and the DP/DM lines
> + * can be monitored with the status of the INTR_STATUS register.
> + */
> +static void qusb_phy_chg_det_enable_seq(struct qusb2_phy *qphy, int state)
> +{
> +	dev_dbg(&qphy->phy->dev, "chg_det_enable_seq: state=%d base: %pK\n", state, qphy->base);
> +
> +	writel_relaxed(0x23, qphy->base + qphy->cfg->regs[QUSB2PHY_PORT_POWERDOWN]);
> +	writel_relaxed(0x35, qphy->base + QUSB2PHY_PORT_UTMI_CTRL1);
> +	writel_relaxed(0xC0, qphy->base + QUSB2PHY_PORT_UTMI_CTRL2);
> +	writel_relaxed(0x05, qphy->base + QUSB2PHY_PLL_AUTOPGM_CTL1);
> +	writel_relaxed(0x22, qphy->base + qphy->cfg->regs[QUSB2PHY_PORT_POWERDOWN]);
> +	writel_relaxed(0x17, qphy->base + QUSB2PHY_PLL_PWR_CTRL);

Please use lowercase hex and decode the fields of
non-electrical-tuning registers

[...]


> +/*
> + * qusb2_phy_enable_phy - power up regulators and enable clocks for the PHY.

Isn't this just manual runtime pm?

[...]


> +/*
> + * qusb2_phy_forward_role - forward a USB role to the controller.
> + *
> + * Only called after charger detection confirms the port is SDP or CDP, so
> + * the controller knows it should operate in device mode.
> + */
> +static void qusb2_phy_forward_role(struct qusb2_phy *qphy, enum usb_role role)
> +{
> +	if (!qphy->controller_role_sw)
> +		return;
> +
> +	dev_dbg(&qphy->phy->dev, "forwarding role %s to controller\n",
> +		usb_role_string(role));
> +
> +	usb_role_switch_set_role(qphy->controller_role_sw, role);
> +}

[...]


> +static void qusb_phy_port_state_work(struct work_struct *w)
> +{
> +	struct qusb2_phy *qphy = container_of(w, struct qusb2_phy,
> +							port_det_w.work);

Odd line wrapping

[...]

> +		status = qusb_phy_chg_det_status(qphy, STATE_SECONDARY);
> +		if (status) {
> +			dev_dbg(&qphy->phy->dev, "charger detected: DCP (dedicated charging port)\n");

Some of these messages are overly verbose, like expanding the TLA

> +			qusb_phy_notify_charger(qphy,
> +						POWER_SUPPLY_USB_TYPE_DCP);

Again, odd wrapping

[...]

> +	switch (role) {
> +	case USB_ROLE_DEVICE:
> +		/*
> +		 * VBUS is active; start charger detection.  The state machine
> +		 * will forward USB_ROLE_DEVICE controller only for SDP/CDP.
> +		 */
> +		qphy->vbus_active = 1;
> +		qphy->id_state = 1;
> +		qphy->port_state = PORT_UNKNOWN;
> +		queue_delayed_work(system_freezable_wq, &qphy->port_det_w, 0);
> +		break;
> +	case USB_ROLE_HOST:
> +		qphy->id_state = 0;
> +		qphy->vbus_active = 0;

Please keep the assignment order the same between different branches
to make it easier to reason about

Konrad
