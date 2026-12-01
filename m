Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129005;
	b=ecUIRc5ZMUjwyNWp9g0mewdTzFNRM4nZ4pSOuNJ79Tv61BNUS/WMwf4CUhSafsxkEWF9
	 892QS9/YMUeFVu7tuboRLt1UG8TF8gUw/oxQsCVN47OajpwM1XmVlvQpqt7CaBwFuOXfR
	 KPMuMbDWmggHxd1MgHr4mbaEJ3Nru1Q7mbLrWoEcC2TyFk15GidAmXETr3DgKyK0k5zE3
	 F81ncUxFXz00GW9TlSS8ApthPS9PWgAi1ECnyQpKLvtwKpT4NqksIoKPseqRMwf7SMO5E
	 hmgga5VEiYNpH3QuxzREeVkdrQ1CGmmF5v6M76pvjDwir74xRe6LTM7sRi2EPMCFJfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
	b=XISVjFwiT1JHRZck167g8DjwxnuPK6VF5TVV/bxol/rvezc/VZnFW/mRa4qJG5mLWps4
	 E+j04UcgGqnNfRaajNQZp4FO9hwPV/KG7djFeKwjYicm8IlfoDddcQmcJWT46ItYrXTOr
	 Q+aJn8cAxhjGJem8ha/i0DPKHT1d42vO+ccS9WG3sciYepkQb1PY5rX7gnvh90F96tDdF
	 0YgQ2rx75vG3FpbF1S6rYiTLnUkXDyaUF6WMqSkP8XhF3bcbsi+JF+spo5PoBaUVwUSgq
	 zntuWeXX+myHbp+44WtFN3pTHhPCGfVUXx9bPsJYRQs42wbGirpk3VBxSvAvphHrFpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqfLXWiT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE08F606A680
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE08F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqfLXWiT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQRWK959356
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:43:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=; b=IB8SfMW4gIROyceP
	1V4KIQJKrp0fDLlXkfxSeTDOtx0Rv3W4Jh89/UovXXZVD9y/5Rrmtzz39aqcrJot
	QmRPfN8oGqGywX/v/KUpwDitehdbxD8t2SHHniORvbxKpRnaDld9w5eUsW8dCfh6
	bZk+bbTCIceV/lbiUnp2NY9l3wM3sPOJdoDBrp9BjlWxucNop9MASImIgnx/mIve
	WyRsao74y7yK7sEIDx0bKeVey+7E8ieKvv0fjPKIyzc4zCEhbrC2kVUJccVVXU6V
	++ybKNv9QiHSIR9W85m+cCJ5BA3cU9EyLgLSnnt9/RdcDFE47gJK0VeyZtg7HI9o
	N7lYUw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21eph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:43:23 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc781089b9so373746137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129003; x=1796733803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=MqfLXWiTu5SscIAcDhAozAPwsA/PZq3CGLJiYxN9wESV/ESFLYed8JJDUMof+TnS0B
         jRRbnu/J7BCYn8WZH5Fk6e/R7EGhpdsHnuic0RwkAA3mfH44pdCV5vynzzKoALNH3Csc
         mi0pivLnjiISO0E0O+RYJxdVVCeS49sLiNLoPz5DNpZPQDeRqwJE2JnyCs/8lCINDsiJ
         1otEWDmy1GUwjjMTVAIHQMQggzhz00lhllxgjQdTN9izHcjlJ+Fj8piPDBM2w7Ysz0AE
         VRhCgQOKWLcGR3AOXkQRb1Knk/JmWWbbcOmjLFZWBIl3GL2KMd2w4HlPCngBxX4zpr9O
         XZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129003; x=1796733803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=mNms0ZW5nofVzB5aG/trB2ReQoxecVJgZmSJxNUlbIUriA3v6ijPBcxRFIoENQRiUX
         SHNr36a2TtTXwNOr7M6ErnBJDoUAvpRcOtESMqTNSa54uUMj6GlPITiEculVNVXqJUiy
         6rpmYUT4xGuGfjDda6QbqRyKgGAvrN7b+P/6f+QmnV+vSPxZhgs9K1BTh6cwyJ8exL8b
         YeqJAjM08GKlaLJcQklaLrcSGY01VOA0ZHbiqOvE+/Bmp69vpSTHWCPsJRASRZvES4sI
         XcPrgR7eNC1R7w3CUATtKny1B0QOGExmrAUOmU+4kitXaP/UNQJmIaJYlCze1z7DM9ZI
         WOKQ==
X-Gm-Message-State: APuU4Z/Ya+tHfTR4IRoMGApTMFaiOCNv32MftRBX9Zn1VVkxsrmKUmZ4
	4LD5MZkjfmALfFBr97EmTozxWV5zEt2zJtQmagwi19Nq0ygD4bFTOwMmN0Ux8mwTcOQYEzC4UII
	yFFIjwFodfSXSikJHE27c60WtbuQMgq+aAgOz/vkdxAhM12s0h6ySLKXQoXRL4eoJWqyb
X-Gm-Gg: AZFdTZemUL+M15G8ciDpUPvlHoa1uPKmIvmBbSr/izAhB2OFG7X9R8KYbasR4ttgSpi
	hlA7nR3HktU6rejbTaLtBiRdYfGmA/Ccxc8a1iPLGJNVjWu+6rqW29ZsQcJTmQVRpRZ9mO/Q+1z
	NSeAfTIyAFFw28+JUoy+xbhaU2ZuYe4dg4PERO8fsJm5sBRFzWEYrVRuTki+VmIEy96jM4XWVoi
	hOSSDk3oj83lTzk/YMZ4ylNrcbNUVSqHtD6nSdEgi933QvH7a7b8qjj4k2qGcqzAFD5wzezvXZK
	xehPWeY0I5tbupUtANx9VyUBX/SqrQQevlMmqtnmUt3J5+oibhpWVwTFcM85ocio5KQp+1wFTzI
	IyEsWK5RN1WcBUJRAoO8iYxKtkJTqfE3ucUDCSz6/0qdn6gmFk2ivI2ooUGUgJ/J7QWyASw==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100428e0c.5.1796129003175;
        Tue, 01 Dec 2026 04:43:23 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100410e0c.5.1796129002797;
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9395sm602135866b.17.2026.12.01.04.43.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Message-ID: <1e46938e-a3f6-4708-a74e-3865e53f2276@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:43:19 +0100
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
Subject: Re: [PATCH 2/7] arm64: dts: qcom: eliza-evk: Add DLC0697 DSI0 overlay
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ec0eb cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=LTjeLOiVVxEq4A0mtWYA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 0Onhb-z8yoMSRIYYk5LtTZdY2A3q2RKV
X-Proofpoint-ORIG-GUID: 0Onhb-z8yoMSRIYYk5LtTZdY2A3q2RKV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0g7n5fmkuJEO
 j2giLPvYDAi+21xSUMaybbr3QUUNJ+KUVyqKorvHq2L6YqaXUclXYBl+RH0NpsqMz7iSbuMH6ir
 +s2/8w6e1J/GoQhUlISzDv5pwr39CjI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/qA5azTpkBcN
 N72Qn+B4GeUE+r4ib6XELq/Mlf0apZFvZ5s6WWkLHMyGubum1e8ripD+/rsU+qj7pZw0UjW+A6U
 9qSbjnJJdpB3N0AJbkO4Mcel69V64i21JJgzGvtVBWe+/FCdEq2ITRd/wUcOodP0K3i7l87o3jK
 1729aifwRiAzuOhpUys2L2PeaB/T3lyWyJ/64Q7soXkvS5PLnTI0vTOlKT/DMUbXKofWNezEkhV
 lM+US38UFmG2NXgGXAlDTx6K+zTbmsYN6cqe+waQsKGn545Cc8SOGqEunTLJHWAuyRFEmsoQE9/
 oc3cEoDylaFrXqXS+On5K4Crri7aK5fOqtQBeVGQmcAa471B/JBMEud0H15tPHi70xJIUqjJxVh
 u9Wuom4SOIsG/4i4jQtqcpaBZlUrc714GWxIihPscb9PDbvg0esN2/ze7BdIOgD5WlmAs8pofzV
 I2nRu3wNmlSAbRkVg7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the DLC0697 panel on
> the DSI0 B2B connector.
> 
> The overlay disables the default HDMI bridge path and connects DSI0 to the
> DLC panel. It also describes the panel reset, TE and backlight GPIOs and
> uses the display bias and VDDIO supplies provided by the base board.
> 
> The DLC0697 DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Valid sashiko comments

https://sashiko.dev/#/patchset/20261127-eliza_disp_all-v1-0-a18be7f65fd4%40oss.qualcomm.com

Konrad
