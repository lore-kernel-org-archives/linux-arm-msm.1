Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500346;
	b=qfXhNrALb8ILpiwHUUmOCg/4Qah6QBKorD3z2idonwG+GHvnNKoIN9YkWU0ZvgUtJYP7
	 kT/96f5BXgyQickmu5yKjO9kADSLQ+Jo+79nQ3y+6gqueenGOg9ySEdQ4kwJrCdibwgPA
	 YuKf5K4sQogx6p983vha9h0SpiKT2vDd2uGPqT1eCu3AyfMfy8A+gAMnATAVoKNEJ507d
	 6uf2y7ZDw9CY5RwY2Iyt2QNvfQaHxRr5fQa2/lbApVD+vpCMgceRZYl7ePGbvYzlP0+mH
	 kmk+0r+6Ei9RBjNjyIHamiqQykF2s4NPbQmuvzEzvMFo4ycmJrJb48b3+JLjuGZzwZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iogJeu472x050IPOBCyTEjr+Z54Pd5UzjxPKvPb0+kE=;
	b=Xrxz4ZK6N77iMvjXCDTXEdGqIWrgF/nDdvmhNSLi0AIAjSzfT1PZiS6BiorZQUZgaTt7
	 At9ooTI6skdS2xtNBsjr0q0ijpe7gR2CFdOfe+tj0o6dyzzC2QgzDNUOL1e4z1SKn/kms
	 kmHBwzAevvP/sAzl7DeLTbFk1nn8Wf7IVVS6SpPpU2UWJE6/fmAftxXdR80ReD5zaFJn5
	 /gQiArn+/QmVGQQWpLO28FFrItah3+VESaQa1TdTk/p957Mc6Hgmlee/QC3HQzVNnZy3K
	 JFf0I7hJLjIfjQu9ZI26pyUlATU3c/u8hALwxQazMXbwexMwi3um7m9T11+lSQK/E/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRE++Qed;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIV4Mf+Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24557606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24557606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRE++Qed;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIV4Mf+Z
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cV0b3571629
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iogJeu472x050IPOBCyTEjr+Z54Pd5UzjxPKvPb0+kE=; b=SRE++QedaMVkjfCb
	kzBFLxuvGOg7XSVKlgqaSURTDry/he5W1g2qc7GOSPITZI1OwJrmeYZ++6Z0/WkK
	qDihMwJ0S/OD4eDbHYQcCPks3U5HK9OzYJbfxKw8WbH5PWSrRaoxfgN2lfHRXgWg
	7XE48lWd2PJI7FQR078RzdXmDRW/4j6JIhxOSn5htueuULLzNCqI0Z4kr4JFI0ol
	QVPnBfiihD+14Ehx5sIsyMlS577eVPEmXO18MWKi1rpyNf38rtQQ/SOMsT6AmVH+
	rtdcMW3EVLp1w2M/dtIk1urZpxJxjyXgFIXdgKDNoGi329S92VoZoko43NNqOQlw
	PReoQA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cb7qd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:39:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495e11a684so5953185a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500344; x=1798105144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iogJeu472x050IPOBCyTEjr+Z54Pd5UzjxPKvPb0+kE=;
        b=RIV4Mf+Z43YxW4tX5xRsi3I17+4CvsciRUqH/Xhx1hVnb/6TkHn6X1MAkWHfShu362
         AK1GkIxfK46UpXYzzm4Sd3lvZrszcinysdA8G/CDEAiiFz3SlQzDrUfeC9Keeh76iX/p
         BeeP9ZGHe8WuGy0TQVHX8yfrBxVxCyvvXDqVnxxkBsNqCQ4WjGTBaMKdafdRkJY+KlVn
         wZ6b9K6tzXJTwkyC0xC6mzOtifHu+YSdPX1Rs1eGNPIoNJ6HZNrKcb7hVUnkzkkwYY/h
         oh04jZ18p1GkeKjR70W4QbReJRnv104mMsEpXSxfLPfPl7219zxpiwN6Lty2bgFHKl6u
         9Bnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500344; x=1798105144;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iogJeu472x050IPOBCyTEjr+Z54Pd5UzjxPKvPb0+kE=;
        b=nCGbp0N8mlVj+laX00/pguaSWKZbXPwgJlpnrNWXAnt0twRpINE4QFs0Pg9+teKv2S
         r6RkKbTQ1jYuCcSGzG0XrgP+CXKiOCOU4/o0zcLmonkfS0CJO1vSPqWEweatBgkpQzJC
         e3gf0rvPcGOm5AxxrTKqqDEN41y0KWzlwtDEeWFeX5Lt1K7FIr2NJILdNWmNhziPhdMM
         ih0A9J0ag6vKqYChZX0UABAV/0uY29H/UDMjnUW0fq+fWp6UULo95RvG996hLnErGDZ2
         MXi/7ZrAhawghtwPfBSAscK4Dbduv5tI99AwCzZOe981nnVk+laKM3scjYZjIOeDyJYw
         fcZg==
X-Gm-Message-State: AB4q+uGYZsJjE0PeZUhR9PqdjwuOkT3h9EsaSKBEY+ULJEMwJqxVaxCW
	8momuVeMWxcko2Opx+f7j+9q4IFrqoEe6TqRUm6ZEkYOMWweaDm09tcacH+84Nvj6pHZJcJGTr3
	LTFnw2DatMmsqyK5mVlwog8dYj3NphUKLfdGu3tQi51OBbJpIAHK5O1kANSFRt6VK5/45
X-Gm-Gg: AZFdTZfUz6y0SgPROGkB3xJKHr3YMQtts4Fe30AEsShicDaZqgHjsrsevU5soflxFa+
	N7ud4oG+dI0wUld7cOcSUXN13oCKF+11XF2KqouURYrAE/0fG4KsOmDUO8/sw4agEQULg9pk6JG
	S/eQOAndAu0ErUDgqp10WCY5s/gxRAPJpWU6J0EFjVc63mfUxyJ7tQPQlRZV5I2DqpSF8K8CNRW
	VJVhzL/oZIgTljWqQa6EDRpVHc35grO5b2Z5oJldAUuh9OkW2XIzPwbs6HM4KJ3qPK0nGc9RW6P
	ZrzEQj6zmJYW/C5HLVlV0q0Cyk+jywMTdlHWHwccbcsR+CoqFoPScKBya0fkW3CPl80U/IDQ31k
	bX0SW7dWOObpy7E23jL5KKg0/onqXM/nuQiA9+RkIvFOci3s9aRXr3gy4yuLJBzipnqMVLx4CS0
	RVGMlmKA==
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr221147285a.5.1797500344514;
        Thu, 17 Dec 2026 01:39:04 -0800 (PST)
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr221144485a.5.1797500343896;
        Thu, 17 Dec 2026 01:39:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm158089466b.54.2026.12.17.01.39.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:39:03 -0800 (PST)
Message-ID: <fd8da1af-3c40-434a-a4aa-97afba453d6e@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:39:01 +0100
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
Subject: Re: [PATCH RESEND v3 3/6] arm64: dts: qcom: sm8250-hdk: Add FSA4480
 USB-C protocol chip
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-4-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-4-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fGNA_eChSJYPtWRUBPe6Y4gTOqT7i3eW
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23adb9 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=UqCG9HQmAAAA:8 a=jkC9vsnVIRBjd78cnkUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX8LXS1BKdPhye
 JkLhTgW5AUFYDyy7/NPPAn+ob/UX5WGfXQT+SzCW9zFUY+7h9OzxFN7dCEjP8oMqiVrWgDrW0rf
 EeMyema0OmDcNHXVGJLHBClYeEzytus=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX/qBjXdYNsAYh
 XxMq8CrmbVnEefGT3vtNeu2tr0ZBJ8/7TQmkmrNkJnBd773jv28xPocK+tZYv99rJJXAEAl0yi9
 F+pRNf57XsUdxcY5cydvy8/2QLpab4sEXuS55wzwXMPM0Eix0niL63qFRrIwVQYMheA/Nt5L5vg
 o+R4lTM/arUDYWEdCG7TjZZUsPgexofce/Tc4Ds2serXL7mLauMMTZd4YzYJLo5FlGCSkEUFQ75
 U4RDZ6r7C3XZH0YavctPEb/hhcFMublICoW4z/ahSBWE2q8/TraOW6XLsefVPVNtVp46ImFK/Zp
 /fhr/z6Xs+WP5sOxvuIAfM8nJ16YoZZeH1AwurmmxJgMZ+UilyFzuXxm4rPFB385QwHWUGsvWc7
 XNFz8MG18RZ4ppxfkOqsudhC6dBQwPRU/+Uw1U2/zrQt1uNfiMoBnp3uOYtlJhICjrNEJXfCX8b
 hV0GhugZwRcydyazUGQ==
X-Proofpoint-ORIG-GUID: fGNA_eChSJYPtWRUBPe6Y4gTOqT7i3eW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has a USB-C port supporting OTG and DP altmode.
> This is implemented with the FSA4480 chip,
> which hasn't been added in the dts file.
> 
> Change the USB controller mode to OTG.
> Enable the i2c controller for the chip and the dp controller.
> Configure the PM8150b type-c module and vbus regulator.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

[...]

> +&pm8150b_typec {
> +	status = "okay";
> +
> +	vdd-pdphy-supply = <&vreg_l2a_3p1>;

Please keep 'status' as the last property, with a \n
preceding it across the file

[...]


> -&usb_2_hsphy {
> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default value, so you can drop it

> +	usb-role-switch;

This property should be set in the SoC DTSI

Konrad
