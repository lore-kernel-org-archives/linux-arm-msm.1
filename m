Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414274;
	b=IOYrQBhC8d4sFImfroTagax83P1VsufvNxAA4s7Nmx+kqznIO+Br1vDJpNBjScT+H/+K
	 XK94BQBnfHjXYc6Bbh+y8kOFlLB1Ch6/r4YFW+LPR/C46J+Gvav63VoBBQf/uJzUyW8s3
	 qsF0p2SgZCvorQ6WZ1W9eZG/PZMz6vG9nxsx6U11pDytr6GUJrlaoXgo3md4rx2KsoY8u
	 tYlTpQEzHlEWyatimppc6ErYmFVZQ7JEU+ljWY2/O9C4gx5q5kVLboLcPUiw1JSicGMdJ
	 IV12TB3IxpjfRJ4HbI1PCgzzCC42Bs7SJQ3auKrcp8Oi892jvmRR4QNosfEfjG7Swxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=;
	b=1BujJtHuuIfqVismqa+0MiSZrmyKK5qDc8hClw17S4K0x6tmXngalOL5fCblcZbiO9Ve
	 U7ikrtmIZMM5y2ZMb/nb2ftYtRFB4QxP+El0+KL80HDP1IGsVvTbajCn0a+VL1CvPc5Ie
	 gbrJOkAkyiqV2H5iCz5msMXU7IjqS+tukHxhEBFvRjErSFcS+0+wAfbjBzux3cNQl+khw
	 gn8HlOrrsAYAJz2QXtGVR8mC/mq5fWYbprEs5PYGeAdLBVDBd/CPCNdHHPSX55ZCxhqJR
	 q6iognO4Neofa5NxRcb45YTbLzh6tnA6nkzWLinVB6mNtneurLQB2EnBosnfRtotEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV8YrMxq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LUSrn7uV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CD3606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV8YrMxq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LUSrn7uV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BR5X425735
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=; b=kV8YrMxqrNEW9j/w
	7Tmyuuy0dguXBigatNBmaz3KGptrx87cOwU8nVHJ2C8YTpgV5S+rMgs1Og515O7N
	8/4H5Nrcf6NWz2S9z2NT7DdOBeWAnINZih0zQjFjJBZ/qVohidOMsofYW2LZvchA
	tjjMlXe7NVOsK2YGBwN1fB5Z1KYF8V++a/y241a9Umqac+F6A9B9Rif1xiWV7opg
	bqh0/YMJU37hU9fY+tqyodyTwf6YRTUil53TMXHMHs4nHLc2MzbWj/xxq03Eyg67
	ejHYlojyTqPPUd7NSYn2UNh9Ex/lt5epbu0CiaYTZwL1rA0pyzGvAY4J9KaTVbsf
	A9FS4g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1s1mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:44:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so3243091cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414272; x=1798019072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=;
        b=LUSrn7uVV3eviq52f1DUMR+q7QdhgeDaAljO6LFOqs+hbFZb2OWrqGP9IiQpd2r1Xy
         flv/09ATEj5EWMg9fBvJPZTEDiNQnW+pXPsIc/THrMWQlG9ZCTKDjN1UdrSL5RR1byA4
         rLCffht3LkRmGhZZZVPhU/82FlALFZBD+26iBNL2wGZSJQ+/5sPmuXzT//ISLIYc1z+4
         uM3dOUHM61q/sOj7uz2rf3IR2M4nfRBhV/6fGYAQ3BUTkwoZ85e9W/3zGMteA5b+LJE5
         shvECYxT/IGwsmhuwHp+b1i6APawlitG5CPIwBouAVVR+/AZnmAHm0yCWzvpTEd4USvj
         m1Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414272; x=1798019072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fw+rXLm/Zv1crMZ+jD2uj/f2SJ25JK5qv9RFIxAyrNA=;
        b=keHzNMKFMvA2Gkt8gc+/Z6OpcgZji/mQtcUCmh3Cc/9tmKWpVm0Neduch7qcbnFbti
         hO0in3FS6X/x3xACbqadDzG+bLKWs8pVg9gw8kc/DYX3zYfAd+Hmap1Ya2ug+dZkpqFy
         3duC9i8NjbzHPUzGp2cuH76QYvP4qiw0ESd7oi0xebeHKtCvPm6ZNyX2tfwfQHJHPope
         LvjrIlP0Y4XMNwJshZdzZHPYeYC/aiOMbZaXPB3D7tgc2cPW4nea2m7l4CJLwDF9fgh8
         sC54RRJyA3zEGHyk0LjX/5dD7rcUDFKp5sjnny51uJN4zQKh8X74fhRZXQAehKJO1ss3
         8SKQ==
X-Gm-Message-State: AB4q+uHTXF7dSf7MzjAFw4cpxw4g+EhmbDIDRbK/JwViURLvIuH/WEc/
	S2mbB6zmQsbMN9KbNQAI25XVZj8npK673Z7hZYnM+6PI/1SHXDvGzKSc2vpmpLBGVkfbfLsP5Ck
	qhBx0y4JJepRQJzFJ97qDNMm/Dg/d0PH2PIIhdTTJ/PtLKEp4Axd9dPqtQ7MupmXAAwJk
X-Gm-Gg: AZFdTZdsUbSoFauljuwNWzt6a/B1RZcYbuyDbqt4YzACXbuiE8QLkwXMUDBbKx2j51a
	KtWsToqa4qPpslZYqy8bf3cq+ior+1nIFKm2QsqzBM2/4hkc67lVfrvUTWVjpjjRM59nqzYFQR6
	5v/RNYVoIPGv7Ohr7+BMhg1D0NUOnJSoqgMG6R1S1RPPL6CyMlFt0ImSx2Yulru0uz0MJ5aNZCX
	2BfZRfqfU6YTEA2JY1uvd6/gT4CK7DTZZ21DQxekY4KY+ClLvdNifV9o1r0A5pvN9OxyxACULYu
	h8eCKj/6JVfY0NfKqV+d+GDY/gsPtY8Tz5WluTJdYymsgUtinHCne7ema1kASrUbrz6ipbax0DI
	/+bVLPJnkXV8wardPcP6dSXm68qeFO473QKqtLKK9cjMOnQFygV4hz3wh64p/bPYO5thCOrREBo
	N9d+PV5A==
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr41568891cf.3.1797414272271;
        Wed, 16 Dec 2026 01:44:32 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr41568651cf.3.1797414271854;
        Wed, 16 Dec 2026 01:44:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm62114466b.83.2026.12.16.01.44.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:44:31 -0800 (PST)
Message-ID: <a16f0875-101a-4aed-a2ca-f5f2a946b581@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:44:28 +0100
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
Subject: Re: [PATCH v3 15/18] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 supplies
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-15-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-15-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXwmIikoIJQKF+
 5WjTgK2oZ7MXacy9mmDMHYaVQBgcDnxzO0m5gtJ5H9Y9Fearb3OEv7nCZN9fhSIi3k3HeKzr0bp
 m9ct1nCVxiIcEMqWPfERc9SKN+tBhADpxlGbfu/IYzXuEkHFyp4TQkenOJBNJtJIahUlHXWroV6
 C42IsGeGfYBFBzfUGZOIutnAqQzm95h+tBZUeDIm+T4PZsMBojwdD8w1x/Ug7u4LWxVWO5zGkg0
 c/gcBDmO7o3ZAqySoeYKOyeEhTDz5H86PLgYPt93rqd520BlvnAumtrQgmIYHHqz1ZYF8RbVlJD
 3fF47DoBfWaSWzhiDIsxq9MNXg6Ep4zlx+ih/UGE0rSwV3rCEV6dKkSe7cc20berBAM8TzNY0je
 /a3h7VoQbBZbrIlW33Y/I/WpiCY6y4S0JHK7YXzddAayTJ9P/6zq5DcTkYjq4MNyCpOpwKsrIyK
 DyblCE9CdLIaYHwJ4aA==
X-Proofpoint-ORIG-GUID: _xoBQ7wKhfxzUmHzmuhDH1b2cF1cC3yS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX5IBAJuQoTPra
 HrzlvFHv9byxQfcHJZliVjrWmb0Y7IpQoJjR7PA72DqpptKoBKC94d2z41gZazKa8++HxwgjvnA
 v0VqutHEHdb8bIKIPSW9EaMzcrdkxX0=
X-Proofpoint-GUID: _xoBQ7wKhfxzUmHzmuhDH1b2cF1cC3yS
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b225d81 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=EehIigDJrDMNvI0xGrAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The MSM8974 HS and SS PHYs are powered from the PMIC analog rails, the
> 1.8 V one for both PHYs and the 3.3 V one for the HS PHY. The driver
> never enables them, so the PHYs only work while some other user keeps
> these rails on, as the ChipIdea HS PHY does on the APQ8074 DragonBoard.
> 
> Get the supplies for the MSM8974 PHYs and enable them, with their
> loads, together with the PHY clocks. IPQ806x has no software-controlled
> PHY rails and is not affected.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
