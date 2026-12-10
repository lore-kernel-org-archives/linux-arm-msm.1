Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895633;
	b=TtFgYd1DL68ng2Vto70dwek9HHt1NzFAg9rrO0d/i6zj5fehknM3ja9frlt2iHBLTXIu
	 8tI74VfgfOX+owRbLItSbqw9Rcr3tl3q5UpGY1ml6yVZCUX8V4F3SmdpcbropOR1MFTgQ
	 BToeBUHl4PUUzf/DX0UrAhjF7iJ2rLDIgPI6CRJ+6uI9CgOckxdxOc8NzlCUkRawyrUr7
	 gVfDSXKlvp16SeWfiavC6YHyQns8M499vkU+RGB8tBu1xF0o+4fFVW6irK0OjzhWJ58Fc
	 NudgHJWfavN3l+AgMS+n68YrnTiavXkFQizubnBeeV+E+ZsgC18Frf1HhklPZJWgMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
	b=16hK2T0G0lzXGvb1zQckBdIA2LRgUYunvKl86lOgWx71LKeqKAsvg4UKfyIegyaR2paF
	 rXE3vt9iwISvjFmvnkSOVf46j00yErboHqmf4Ba0a1TQNQJDRqpwEkl10Pq8fTgLJBAtr
	 r/cu00HmYeClw8kkCiZpiL5sFYJvVVnT6MgisLbShDIvZfc2qIH9QygtkRoME4vclRt/Q
	 8TdHQGnYgZM8IMi2QB/w5JGbC/MvNH/l7IfF0sLxN6h5Hwina1sLzoBXKcpzMI8w+hx4T
	 JcJ7zREIotlxs0s5j7iARIgUwBgjtYYmjAPQvyCjWbt2sHgt4Vbk2xACWTaXTxjAVOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBErvU+p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQUUhGIS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB3A606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBErvU+p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQUUhGIS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5xuQs237506
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:40:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=; b=ZBErvU+phpkFjrxD
	OA4i17rlk/AqoVRN7g9vQXylNUxHMVvJu1P8KBtBKshsLJtbkU67f622RKCrvKPr
	O7CiuwtHxoHAMybc6vxL6pciYKDEpm9LJQpESxCBI8/hZ1V5w4a0kFxWByv0y5KP
	4eZU/X4hU2TYtOKlcw3zLw/Sy8Fe5ON9T+INaxQHOQYGi5r12zS0BHDDEn2Jjt98
	HtvLJbe5mDYGFUVWRrEfzFWBZ45NlwtQxuLYnCiePNuz5ilrllGvA9B+10RkgeS+
	erb336s7YjJ2k+DU7CA/om6X+jwtCFoTL8xt7fdLS6K/CluFl5Yfbmm5LX5+pj3B
	pJjCFw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqm3jr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:40:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so4175401cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 01:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895631; x=1797500431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
        b=AQUUhGISLP/PqXslwQYtShTWB39SIcUJn1lF4I2V2QID9in/jqyjJ9eSaLLWXxJhfd
         9LTij/JmzUrtQ4xx3Nf5ovFitwUivA4Q7+eqh+rQ9GoASy4UvHPr1tIuhp7c0lPgEOeM
         zlZDbdMdaSTtcsdjN1ApFY8mH1osxZX2sTFFfqanmju1zaWW5R8RTUkVS1f1W2Qwacy0
         g5WPskk69psRKbqES1ibnIxwctxtg7T7NaMdDn3ZjrNBwpjRzz7Px0aKPlBqY8D93xXv
         xmtmtVzja2gw/r49cawNaQmO2acvX7CIrK+uksu6CV3mMzMkOZ4/7a/VjB8Hz87DlqnY
         Ia9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895631; x=1797500431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
        b=BUrA0tv7PpbAHX4WGbInn3cNnpN/DPcNQ9n8bUjNJUuXFvnvr5nu4n9MT3fzRqEnl0
         vf5Cp1/XZhb/BLpmqTycB+WgMT05AXiqcVnl/ZPqmBpCXlpic4e8Cnyqq+JBZ76bvgdr
         1HTjJsjJ3eZxLeG9FIjT4GEZxnLZq9sMx/TiAlS0og3zY/bUIM7mY+rQeqrTYz4oSGSW
         cOT34H/gUs21AscoXXAwg0mlGJCI2TUTA5woQM/va6AgiDI4ajwfa8ted9YzWKtn7d2C
         8VM1frW8mAPn+ffRXJlNafgDplLlj8fdqsm104dZrw88zSgk/xh/Frp0S89r58wVrvzf
         O5XQ==
X-Gm-Message-State: APuU4Z+mqTaZ219P3Us6w5FHE3SmKwDIGrn8O5VCWnCPAiGewi121Ycz
	jomZI5XMhUIv9QhnWrlKpk1gY7usPQfmG9x0Q/9Wi7X4UGILkfnsMbUe76v/vyxUW8XQIEROb2I
	XYxw6VajALPMORVVm7RdzsaIszPStlBWD1e8yciHaxf5yEax96qRzYeS0+Fe1yi0d0YJD
X-Gm-Gg: AZFdTZeS6FgbsNjI7+gIdGxR0QZX+tfv+KKS73D7z65ioZtocws2xgw3/j71dW8vE8a
	cwHT3lE2q4RJUdpL06ffbPiNZTTIi7hSXdU/UirKy5hPpGQAkwiqySL8liK9Xj7b6QLfuhRVNOl
	aLa+vykOeCUGdQqU+GQ3NFzFzpw218QvfFe2AmMypppxqIWJTQ9PRFUFZwjek03d3LeRhLFaQ9p
	P8K+p/eDRRvPjOgO6UIiYKHNaSVQc6c2y0FrzoCxX8rNOf8qT+6TfB+BPRAENpnIPbcST+83+s5
	GE6HVt2XFnIHqAFOYv94dVaK1qcHtL52xpDHHsQn1ZmAv0TbDsSHDkr8IbN8CgD/7E4evQYZ4Ta
	mI/FDb5Pmiph3wyBi19uCmQ3eEmGDHgf0WA+Ep/MbkJEsUYgRuO9n5/D7SWgBhzv/eJ9go+A=
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr75513811cf.1.1796895631158;
        Thu, 10 Dec 2026 01:40:31 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr75513611cf.1.1796895630678;
        Thu, 10 Dec 2026 01:40:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d97csm171064266b.69.2026.12.10.01.40.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:40:29 -0800 (PST)
Message-ID: <baaead1e-c56e-4a4c-a393-29b0beaed4b7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:40:27 +0100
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
Subject: Re: [PATCH v2 2/2] rtc: qcom: rtc-glink: Add new driver to support
 alarms on Glymur & Hamoa boards
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a7390 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=v21BGWq_LUSgqmJj3aYA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: vLxQnV2Mm05pmSDfBr9JJQ_y2Ni7ptZ8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX910aygDpyRw/
 gHTQ5g/jzJysmTenp6BO2Atrh39flS98REcW4TR4cHXXiFNPctwXIgwFrZhP4PCTnnwZJzvQEud
 CNq7xISSjZajPaQkkY/bYjdYj4cyJ9Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXwbsgKb4wGEEK
 7vMkZYXNvueDq+txcQLZSKBtyWiZ1zpZjG43z8AmtRsSJKAKU7TqHQDN/JwcHHaXUprlmrS25+N
 Xhn8wHWzSIIQLwKFS1iVkmUUzmtWWf7Y8F1pI4qzocKJoQAuyj5iY3ugf2m2i3OrgARdrmyuFLq
 BHqDjLrxd7NkB1YA+0NSFDShKAEqO5f8/2NdocqEVxYRa28uNH1wnrE+KLu45uvKpV+Vd9rw++W
 N5BWk4oLoEyKBQAf530UuMwHpcybjHpFhA5T14Fvt2NHy2B8IgnsBgfEdxa8ETg9LbBHvtXAu1W
 pC1+VdcIvGdeHoQUjcczFmoip0m+iLO307k4i39OHAPH1IwdDVz2ZK4f2WvCq4Gbf0p/YDdIw47
 iTQLa7qmw4NuUeEFNKMbMMHEQXrh/+Zrv/QxjHxLXXQ4NN9GN/OdVJi/yKuzZe3IvoC60Xx/rVo
 vHXAUL7Tgp2RIfYq7sg==
X-Proofpoint-ORIG-GUID: vLxQnV2Mm05pmSDfBr9JJQ_y2Ni7ptZ8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Glymur & Hamoa, the SPMI based rtc-pm8xxx.c
> driver is unable to receive alarm IRQs. This happens because the SPMI IRQ
> permission for receiving the RTC alarms is routed to remote firmware that
> implements the TAD feature [1].

[...]

> +#define PMIC_GLINK_OWNER_RTC		32784
> +
> +#define RTC_GLINK_SET_TIMER_VALUE	0x63
> +#define RTC_GLINK_GET_TIMER_VALUE	0x65
> +#define RTC_GLINK_GET_REAL_TIME		0x68
> +#define RTC_GLINK_SET_REAL_TIME		0x69
> +#define RTC_GLINK_ALARM_EXPIRED		0x6A

Please use lowercase hex

[...]

> +	spin_lock_irqsave(&rtc_glink->state_lock, flags);
> +	rtc_glink->request_pending = false;
> +	rtc_glink->timed_out |= timed_out;
> +	spin_unlock_irqrestore(&rtc_glink->state_lock, flags);
> +
> +	return ret < 0 ? ret : rtc_glink->error;

This mixes linux-errno and pmic_glink-errno, I'm assuming they're not
quite the same

[...]


> +static void qcom_rtc_glink_pdr_notify(void *priv, int state)
> +{
> +	struct qcom_rtc_glink *rtc_glink = priv;
> +	unsigned long flags;
> +	bool up = (state == SERVREG_SERVICE_STATE_UP);

nit: try to keep reverse-Christmas-tree order

Konrad
