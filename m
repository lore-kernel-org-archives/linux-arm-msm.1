Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138501;
	b=kGyubibtxeSv+4L45qX4L1Qvs6PSSjuu5n/FhYDaTxk/d3aNHSpOFoXj1oYrwZVXwKUU
	 jIa6N6i1yP47lO88x8kmu35Xok9hOL7EcJie5O2bFBZ965KlQyeFmKc7PjbpfGHQiBsrP
	 +F5g3Rq1R1WPwA+RA8PnXhev14aA8RfBkqcYPfFFrE46CsBE6tQVlDjp0F9qzh7nV9REE
	 G2G0UEXXQYIkEzAbHhWhQN4HRR2OFahcZdmASUE/oGwQNTODUvZqFyz2fVxWorqfc/7oe
	 vsk0ZI9qr5FmBRy965ilyRFOoWeBZvo911ob2innkms+0blLQNSvwlLGyLpFSINeUZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
	b=RK8AvJ9FCsf98jJMPpKEOqx6JnQzV+x958ZdL0Z/bU4cDzQ+Mmvnlk1u5yc0CVQ1Ehj3
	 mnNvEKESJBgMdQH4UMIyNmwuSpNmsyFbHn1NsJshnYkW92Bxe/UYYmKtG4xiL95/TZhHn
	 OysC0rGt//UOZI1yituLhWB7Bz2uG04RMMN181+DQh9LtHMM4xnq74m9nKXyyiPrrumER
	 mt85/j4r/gKAgQs5Wa6rt/u9YLHoxTh5zdunJt2DeHiTZ0mqjwH7M92znW5cguVLzYbci
	 AFpbbHDvNMoFd6h0PQ6IOcKArbSg2xoBJbNJ02QkozLwQHOuP1J90m8AhIpoAtGoc4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt55tQIs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvCfPxsm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C76606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt55tQIs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvCfPxsm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7AZB2749755
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:21:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=; b=pt55tQIsJvd9UXAB
	pjJ7L8gNQ68dqayWujDg8qzG34q5uCFVN/a5wfrT5NVyY0dTrZ30Z/41J2Tw76c8
	1nmvWRKBtjRu2i1J29gFrtVcb8xHHGokrqbU4k70AvVFkuKlVNofCSwJxl6uKTS3
	BGEzDAlxmD7s/jczjPifQc3taeITUx0SIMAGM7crZ4dSdZ0dp4EW5x8iKLBheiUu
	g119BegrVzebES1plrCwkVrfKu0W9cu7Ky4JLIu8J1ZuKd03RT65bkSU5slSgFN0
	8Z4jvdEnsZ6iunZrnaoylOW87nmg5gbuRxphGFKd9/uXvz3vS50UcBVcmLq0VrPw
	OIHCCg==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33d3d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:21:39 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-85c1135c288so1889398a34.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138499; x=1796743299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
        b=fvCfPxsmNEx20gSwOLdeOLSdJzmhyLO4KLACdnXTMQLPS7VflsUrk1oVs+MNkWjqOR
         xv30/55/pXMqFPvRCbljObhrMqjyuSMI/WaPqZIN6kal7t4clr/uvCr6418SccFCGPx3
         NMc0bTAmSw988lHGXDHBjSNVe4CDAPRbE9cgi3XloRwBHKMI68qOD/NM0lUt8E4gziog
         o3cHout5DXMbcKgJAsx74bb5iU211XEBhqbjZ+Su4bmtO3Hjosmm2yRm8FGnaM6KE9hc
         7MHJffu/v+BY0ZK6AhsEOkZbvgQdBRxGApQX0KwU3UCV+qmLto1aVl2qc0mGuQZNLBR2
         WRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138499; x=1796743299;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiebkwrZ4b+klkYZSvhexNU83mc3XnbUkFm9LJG/7i8=;
        b=jgLl1LCzeZLWuTEr4wBFXYPfCSgXit3+/fFKyheUpy+OBX9lfzo5JnqD85kQf1OGyB
         LLT9QcDW9eb2V6IwVJZU1xJpSsR1Dd9/hoOtCueNadhUTbR3LQtYrN8CMmpmyoHhZ03m
         QHZRvfnzjBE92MOI5fyuUK4aaByYNkXxj1NOtG22IOWKxvAzRn7J4FxaGEGUviuRc0rh
         MP8QokCMmzBpUbKdJ6qPia+TEsrF4CBv1+qhn69IbZUEaH5PQd4VSagm5SeitjUZ7K1R
         px4/snX2nMtek0AjCbgBx8V7eeuVi0QyHZNGMQn9z42zLG9otbcQSvcNBWJc7HcWhy9X
         IW9w==
X-Gm-Message-State: APuU4Z806LbDbDc73s+kGr/WGP+nd8YnRjyCmeg7u7UIH7DNwygrp20Z
	/krjN6L2sEqi9diXNHwmk0VRIx2SEsIazMt6W6ApYM9x+tofdKfLtZP8LJCx7Gvm+fKdWrb95+a
	z1lqerhL+jZUSAVE5lU+zz9KjiZ3LMDZig+yUVIyruXG/8LLevBYY0fvkTctP4PVO+moN
X-Gm-Gg: AZFdTZdMSa5yQg/2yW1xaAGE0QlJwN6v8AbpPvTAzx7UXpbJeZ77wq+9e9nm+ygHi/X
	W67v6cOSZfkONtWtX01b03Uj20p3bWDt6l3NWxVOnRNMWpkuggq9Yyltk0WsC2+FMjU84fWQgI1
	8mh637Nx8mpAR9JAXmkmImJRpeCa8j8EtevhIs4x9Jt41c34aYBbkbXVa4tIp36huIKWkUZtPWp
	3Hk2Dh5IozUxsYcBfwfvfXwM8tCiGkFNKhRgYbuB8FoiPcltWIastCdZWvQGre+BXa75y8NfXsM
	8YbBvQYv6EQZNZtMZB+XpHpwkyC++IK7eRHyA9mMh1AOytk/7R6igjGoprfM3l1O6cP+ea2+8XJ
	CwFsm6YT/XUN2UmnoyJXiGcNmytzfc+rDvQIs01g9SvlykUx7yPhWmb1GQMHGTVfgPbudzw==
X-Received: by 2002:a05:6830:19e9:b0:85d:4f96:48b3 with SMTP id 46e09a7af769-863153046c6mr44629740a34.1.1796138498581;
        Tue, 01 Dec 2026 07:21:38 -0800 (PST)
X-Received: by 2002:a05:6830:19e9:b0:85d:4f96:48b3 with SMTP id 46e09a7af769-863153046c6mr44629683a34.1.1796138498093;
        Tue, 01 Dec 2026 07:21:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm15843713a12.5.2026.12.01.07.21.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:21:37 -0800 (PST)
Message-ID: <6bbcb368-c4ca-4acd-b857-8762c2943301@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:21:35 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add the ASUS ProArt PZ14 (HT7407NA)
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-asus-proart-pz14-v1-0-84d98e88d8d2@pm.me>
 <20261201-qcom-asus-proart-pz14-v1-2-84d98e88d8d2@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-asus-proart-pz14-v1-2-84d98e88d8d2@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bAvmVlkSDWHVKb3RewkX996xYJ7fP6f-
X-Proofpoint-GUID: bAvmVlkSDWHVKb3RewkX996xYJ7fP6f-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1F8l7CklSi/5
 enzB8ak9ogK+vpbBt4MZyDXViO7qPkKt5q85f3DQIEXh6po9F5a1wObMzVUwbhS9y4FT0ozNtpc
 HhREWShjtah+3tJN6g7t3ie75pK4UNfVXILpcmrUwTNwJYNf41OrkxbX/oGOijjZMG7AMfJ7M80
 TzBaOhF25+9GwIfA4ooK9YPhHeI1EJKH5xj7ZfQ9ZFc4ZR8rrKrp6DQde5o3x5tQHYnfH7kUYaN
 3FhGVZG0jYBYVZwtmq7jzVyGp666A5s9+P+ToUeS+JikDCIWaPNLv+BBcyATl86TMden2MP0lZd
 POs8/tP6veJXAG7bZzOpmPYBcg1w0Sz0igdA4Nck89MCXtcRZmDhCxJgj65Fw+Uurhio6crtiV7
 VDpoZVrlQfQYdbvixXbWxcqTIrg5t2VSDIJWc7HAo2ReauSbOS7jX759bNhqeGwCzFr1J32hn74
 r20Uox5upZGUlRof5xA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX57KvYkoj9Fgz
 4ONkvJ5NcoFFJQ+JD30jXs1bgdZQrIQuGnBillHD/KnYRYt1A81z2bvxYUMMpqXevYxQFJOheWC
 9uDVUDdqQkVcP7LpnEjc1nqNiD6r3a4=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee603 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=x8DW1NNMkryW8w4B1AgA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The ProArt PZ14 (HT7407NA) is a 14 inch OLED tablet on the Snapdragon X2
> Elite X2E-88-100, with a keyboard cover on a connector at its lower
> edge. Its board is close to the Zenbook A14 (UX3407NA): the PEP power
> tables of the two DSDTs are the same apart from the Zenbook's keyboard
> I2C bus and one touchscreen pin state, so the tree starts from
> glymur-asus-zenbook-a14-ux3407na.dts.

[...]

> Nothing here has run on the tablet yet.

I appreciate your contribution, however if "nothing here" refers
to the whole patch, this is a disqualifier.

Having someone else test this would be fine, if you know anyone
with the device.

Konrad
