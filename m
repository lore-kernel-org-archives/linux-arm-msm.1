Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046224;
	b=a1wVeEzyF5y+msQzLdHOMUqj97j7DjBuqYu2FSGzEwcyF5hvuO55/Yu+TPrmIayrHrif
	 vJgjoL7E/ofR3GyTNb48a+KU5Zlu3SbO59a3LI+/yKcQaTmdKM5DDJ9PdvofpkrXuwvB8
	 ckri5g7nD+fR3Gxfuj26J3wkNNEphtigF11W7A1Mmq697ghuyLhoxsJOo4IEskrOBEACn
	 sM3fUCdKo4znIBNlOVtXnZbD8q3kynVqAXV+cKIeHyKprCvKb/MZWJKOPvPK65cbjkq6W
	 WpfS0j7RVrCaoAZHsN0N2R+QPflf7kMVkonZlIVwE57Kn2Xb7JGpKT+piNz8SUFQliw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkTwPeLG1mL5PHPUd6/ubaE0X5G1tn9vqm3h/3KDC48=;
	b=UuNBYWb5+qdOrVq51mMwz7uJb6rZcE5u9ruvYlT9uys+bZdayni+PiKeY59PwnK2m31f
	 i4qMtels2y4O/stalcsZxamSIyG4L3XQCXchOdivKOl9XxJMA2b76AlqDF7AQRtwHcx6E
	 boxxRDOPXpVKb8/IrvAqovc/fbBwkwgwqb9yI70fCklQSIBq/9tTfnXlWsLCNuDdK9EII
	 qWeflar6a1S6ZM+Wo0/TKUs2f06Fc2F5TgW7H0pmHWTf7EGYoIt0JHGl/rIbdSemDcba/
	 YU843A1/jgHxz6qvUufgKQ3qJRkAI9Da8R6wDWjsHMOsfGtYOzUPcGG/tJf0hH3/DmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ad3DpbtI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ON2jUcD1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ABF606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27ABF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ad3DpbtI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ON2jUcD1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CRY2205413
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:43:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkTwPeLG1mL5PHPUd6/ubaE0X5G1tn9vqm3h/3KDC48=; b=Ad3DpbtIQLbUd5dn
	n7F3p94iWyoToq1GLyPeNlT02uqm9S90fkd1bzFHMAiCoWjKxdPH30CVF6ZhfDBP
	scQlTSLuoLA7Yv6nm6oddPimw8ogU72Hx9toDELJb64XjP5mIaiBZcMVjPsvPWsp
	lW2fHm448i7xoUEVDRgHclmA1Vh/eMmNSkD7RVLhmprY9clvSR9CPzqH7bDR+aoj
	PiSymv6RUVUmAV+i+OR+9oktm9/q0utDR/DM2XhfG4AQRII8THXnNLbvnTIH1fCJ
	Q0LFEVQGUVOBb8J228wppQnADe7LrxrHSZ6pidJIbrZGFTmKwRFtmmflhNdHgZK/
	9EBjZA==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfsen8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:43:43 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5734c551a7aso1444678b6e.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796046220; x=1796651020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkTwPeLG1mL5PHPUd6/ubaE0X5G1tn9vqm3h/3KDC48=;
        b=ON2jUcD1Vfx58Sd/iQn0cfj6p+j17rT11secKTY1ykLVuoNNiBWyavFi6Jd8p8AClI
         XbgvBKNlIzwjDXqupd7xKm43cxASZhwcgicceYaeLC9Xmb2EBlRB3+w1xWFwswQycJ0n
         qBbUd1ezfmZIFthlVseBlydjZyIrNDGJNpn89ekw/TqXCoXyDBaEXXcg6r9UIJUjmnns
         Y6XXGhe2Hqqd6YWMj6ZJiPzAyYxxRPNIRTo5NgH4JYWd404aG6I8aUOuCmP75LkypQ+v
         7to0iD53Dn7n6Ku2iGG1Be/e0Kw2cLbsPx4wA9fiJ47FgMCUS/ERw3fY7OtbHcf4shux
         0Xmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046220; x=1796651020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fkTwPeLG1mL5PHPUd6/ubaE0X5G1tn9vqm3h/3KDC48=;
        b=CXiHFoe/bg2s2AZB3j8GA88ec9WlxjPO/GC+lCzudbgkMpW9nca2o4VKBQtpo3drhE
         4xikPSf3lfbGKouqaGyfidBAq4Gqr1QUTvbyyN0SuXC32/hmAX6Pe6jCuBgR46v6ZV76
         ICR+c1C28w33nVE4lh2Tfr+sIAag5KrGG94rtWjZFklzHRzsCDlXVCYFCZsowE/y3bvJ
         jrWZbd+raBNjB545PP+2IZo8Ugz9Wtl+L31/tdywITNuRqFckXkdlm0aBXgN2Vsg3J3r
         8P4RafwO0KhD1wQTa87SdUKGUQc+PoGpl6qaOuUuqviIMYZByZ9XkzAe67PRx2hIkt2Z
         Jtmw==
X-Forwarded-Encrypted: i=1; AL+hErH6RsOr1ZInrVDvUrQ5LsONXg8QJKObpbmGF8tovcSPVJx/onmFapBs2jqQ+eCm2zesHEnb8Rk8ersvv2tZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/ezzUXi5piikrSwDShMvSnqfFjBsyE97aSVkCOmURRrWNwn3jz
	fDwrDbm8hEa1bgD1/C3KRH1FJl5xCSdJ+6T8Mk2OtRKB7BJb5caYSm/onh6xPjLkwwvc5aXww4u
	mE130tBFRnyiH9TLRLM63iLng4AyL4lWT8A9vqFpAaWrVKCfqnN8/V3pz3XPncbmk6ilS
X-Gm-Gg: AZFdTZcQbf9XjpbB7L0Gozn4e4Zw0egWrwLPpu/nWq40aIfFnQWOjrz9FFJwnOy/0VZ
	IeM9pIC/kecRZxjwVM/HWBn60xUs4mlEcLiwIkzFZ1wlnjrqmf7yULyp+x113h3d/5UPbA7/NQi
	MMO+SqBPFT/f+P3kii222Wh613gPjFJolxiMM+yIYM9c9jZSK8T4ez28ZL7jeuGQNyHfzmtRDgk
	Y0Ngcz5+JWTGtOd8oMoTSpwgxB+4wBArCW834ccxRvrFx6Hene0PQThsfgkJ9kQDAXg+d+lFbuq
	ZOmzQNY6hZ95qgO6WNNAr/dBhTyWFLST4bah+gvdfZjAbu5N6QoSr2enLu+RHRSoR03uBR92dWX
	4luetBI4utfGZPTB0RfSglB6YbPPzURU/0fMiS85Vx8vW2h14YX4ekf5luOxCRUxMClHPreA=
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr49608486b6e.6.1796046220478;
        Mon, 30 Nov 2026 05:43:40 -0800 (PST)
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr49608457b6e.6.1796046220058;
        Mon, 30 Nov 2026 05:43:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm13759424a12.3.2026.11.30.05.43.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:43:39 -0800 (PST)
Message-ID: <5a2d3e3a-ef6c-4d07-9d74-12554ae33a67@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:43:36 +0100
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
Subject: Re: [PATCH] platform/arm64: lenovo-yoga-slim7x-gen11-ec: add the mic
 mute LED
To: Oleg Keri <okerixx@gmail.com>, hansg@kernel.org,
        ilpo.jarvinen@linux.intel.com
Cc: bryan.odonoghue@linaro.org, platform-driver-x86@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261130133327.3015-1-okerixx@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130133327.3015-1-okerixx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX5piMbrXgOVyX
 zJw/K4EkUMYqLRQtF1YMcA9Qlwh0GFm2qQ35w/kqKYxFjtNBgCRHSJ7hyyMHUA4t3dYQ1gf2ZJB
 1yqsAHhuSk4HFjA9ZCtjvobUKuMnSBI=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d7d8f cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-zId8x2GQhkGR5NnnYMA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: m2FLWYpwVmtXYL-2lyW0Mdf-m_fmVEAz
X-Proofpoint-GUID: m2FLWYpwVmtXYL-2lyW0Mdf-m_fmVEAz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX87Fb57k4Dixy
 pqFtI1BEl1j2wcZuLJb4yxfJVc9GGH5u/nJBD59sD8ryKBKdrx6aztaUvNLIbvm+3odijc2kFXO
 QW7dPPEVoGmtVX1EBixgA/ihf0kvanZThT/2isIwhcRZIZ2aAx3ranAvLkWF93a/txl6jX0MYXj
 4KUvU2HX/4dSEI+pSHADG+ymsrVKbMQaFLWQYumkZutHYdqOL+oQ8HMJYQve8TyTJfix6SFESk+
 lhgslovaY0zmXfAMIKDJmqfbCjXaX/TXZGgsZEx6z/ctfu/MAkQtzEH83fUagBGM14mEOUnZx00
 5/aeFodjIYm6NSJjGi2PhwN/qjz0DMw9NnjmYNlnHD+jSWreGyh1xFQnTKfgUVxd08+yLKZ+Sd+
 e1rPkJgfsAVptWFjyF3BLYvQBdyK5V/OUjDNUEOs0D/3Iz4hwaY4UCqwFA2OYgiIrbzQVLnUkFk
 L6waE9Fk0mpLrmjVMNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300054

On 11/30/26 2:33 PM, Oleg Keri wrote:
> The mic mute key of the Yoga Slim 7x Gen 11 has an indicator LED which
> the EC does not drive on its own. The key press is only reported as an
> event and the LED stays dark.
> 
> The vendor ACPI tables implement the SetFeature method of the Lenovo
> hotkey utility WMI interface (CE6C0974-0407-4F50-88BA-4FC3B6559AD8) for
> this LED by setting or clearing bit 6 of the KBLT byte in the EC RAM,
> the same byte that holds the keyboard backlight level in bits 1:0.
> 
> Expose that bit as the platform::micmute LED with the audio-micmute
> default trigger, and select SND_CTL_LED so that the trigger is available,
> as the ThinkPad T14s EC driver does. The LED is turned off across system
> suspend by the LED core and restored on resume.
> 
> Signed-off-by: Oleg Keri <okerixx@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
