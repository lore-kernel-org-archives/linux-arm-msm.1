Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703507;
	b=LWt14rjBTaozKMVT8Sf5xQT2GiOo6doATWMV9aUGcHUFtcuq3q5xL4eFyySSQZhOOA/0
	 /RZNqy1Q3rDkOA4apAbV1H2T6/JJ1V+CPlHwH6YHvOL3bMJ7NbKDeg6DLlkrnKdGmijAn
	 eo5VS6GdCKV753IDTmv9CTs5f4EV211d1KyLQjVsckga8xFMKiGOGnJSxvvBSz+97UP5L
	 EWv3TfB2AbP3jM0B+l/iFRvEk4MgPfFkN5cbLGQRE9+lEPV+hNeOgjniIiBxHFuWGxumE
	 RTow7FzqYz+LcX682gfnS8JTpxeA2X2rSMaUjnJeYd9WYLOYUuiCJzWTUTGi3SChVRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
	b=tDEh/wYZZP3qQ74G8z3HhsdDW/7D7sbEGx0obTdOdIHYkuZy/0Lxh43uzgSjrEUefBBG
	 +JBwth4bIvQK4o3mHfwM5ppVp8Yf88SrR0eJUIlt7L7oDPtUDh79rw6cJlePSDCq1+jbg
	 /F1kDcSXFnZ2gepu5Tkwaibb8I9zWdHkAkbBfY75Seut3eRSpgmbCyQj1N7J0Jtj8Q/+1
	 6Je/yE9WS/X2Jjg0RZm1OSImv7XsoR0ylMwTcMG+9KiCJJkRb/ODXjJjZ9YJCOCQWohCK
	 MB7sKD4+jwJD9Us9jh5X7dQqqqm+NR4WOBmt437s4GCdLDj8AoE7cszZJu/uFDGQCJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akGwBuvs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbP0Ldxk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944D6606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944D6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akGwBuvs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbP0Ldxk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5u8Qv1366184
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:51:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Fj1D9pzfXZUFJdyyTN+rqbm/
	5H6RcLmuFFP01bU2DZ8=; b=akGwBuvspUnn59qBeWcLgPTJj70/Sp2wS4vveIJZ
	yFCguHUKRt3edYUVELqtAsZ68Rfye+XRnxkk2hQy/O1ujD0RF8XcgSZCCbI/NZx8
	JKNUYBmkkrHogf0DHZePd8MpCTj88OadHjgD6qi6mInHEzebi3TJyAJACEZXSLzx
	qgI1KlEf5ofjyy9fRAS9cRq8Fx20AMj1zyHSQqHFCv/s14mofb0wNbM1IVd4/22D
	iKwXOemSYf0+fvXjUzwsObd5YBTVAg4b6yI7l4QoOxkyNM9CBlCk5qSFkmDRALoe
	msUrh9cNrGR6xjFsYo+Gn6F7dCzRHDoxs2wPcVNUoFuyKQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1t882-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:51:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7622d0c71so68763035ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 23:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798703504; x=1799308304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
        b=NbP0Ldxkio2dfkyXnY+59MfHznMA8x/yj15vo1hXv0YR5Qdfy4AG8OluuGEMon/MKZ
         fZRI8hTquourjcZjfEbRONgnQekAc+hyvjKDbTx+rWnvtkQpDdfgY6bM6PxTb8zoiYXZ
         K19aQi0iNThpE9jvx9jmP3B8aP9A1btHnonDu5jOs9JxAwbG5At5MuBIpva/772Vsmpb
         hGBgh327k+bldWBxR62oTDw7gYB/q8cDl97gSpHkUX+G7QPrUwT7DyyZ0QFLUJjCVWDU
         VDkz0eAkbEl6LVfCpEu49PTd22LM/PS2Sip6pqNYQ4OW721QH8HUfov4khGzRaWYxYNr
         qA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703504; x=1799308304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
        b=FHaUHmuFdZdND8aLUyiqbmGQIHN2DzPmcm8JRaDZjKHCqHIP3PYjlj/kM0hpH14aj5
         p/mwL/5blI4BfcQFw7sZeg5dxjtuLhr0AGdJUlrHo43WQyKH7qZYhS7s0ULt/AnwNG66
         K60Lnk4ZEro76tvfVVAbckHrdR/P0fcgykE3xiamuYopCvafkb2vqHUi3gmf4HEfYhnW
         lW/soL/UmAoqe85S0e+VLuO3433ntB/3xPWUAsMDcc24a2cqVlJk50NqiAUg+X8cRprM
         tm0INxjbAkgKi9r6gKIVualG4VSRrJ35jF2Tget1MUUCMj6/iA80vF1ENiaAFgtkaA4k
         2Nig==
X-Forwarded-Encrypted: i=1; AL+hErFYNU47kqoB9BzvJvxcqn3+zGMIaq09JQ41IqlRpGurJLchqLM/00er7stv3pAJNBDRJuF86HWG+SyBvl+C@vger.kernel.org
X-Gm-Message-State: AB4q+uEyScW5sNrLc4n9+AiZ4OuRiT6LtKljl4cKTzbRiYPwxuSzBkT8
	T6JdKbMFPZFZymog1CX9ue7x3XxIiNY5S795uMZXl8B+owrQkeZ9sfFFV+R6x3/74pK8bX6gOkb
	m+P3a4d4Y+DPJ4KMhRhozSB+Lq/3CfL/vjiI9A0TDwlu2tzMhCMRhrnx/Gs/x5aHUWkON
X-Gm-Gg: AZFdTZffsbadR54rEoPohht6J2hufDlwETKOfouHRyvI8NGbgQgZbeyhbXNjBGcfi4Q
	Jv0g7vgDI3sjKx8PL6p85gUFtoju/VReg4zODlPUi5CnHmoZAa2RYLwlrpI7GASNGkinQjuKc0Y
	oksxi4gSCw709YoReyNVi82YmMYdQ3Unw/yUjK7ZJ54kskNQdsLv1K+7h2usJiFf7BNiAJw7Ezp
	LbRs1nDbeMxuE5bc/RS98/TaxZvGNtAp7Zy/WsrpweRohwZlq9/jZKZ8xIMl5nOOZmCFeOjgVBN
	YjKwu5x0U6tNtuc4pfL7JUVAMl7qIlsD+q9SfLnY+cvXbwsYGQYlhojBfq0+xOyjWVdhqIGdURL
	OGuV6v9r/p5iaoesqdPQdHr5sbjyaOnwlqa7sOGRUw3sTqwm2FT76yH/N54FcZsWti/IL/j1XF8
	ZN3/ZY0FtVHDZKQcqEkKNCGu0=
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5197 with SMTP id d9443c01a7336-2f88b37527cmr22100535ad.58.1798703504319;
        Wed, 30 Dec 2026 23:51:44 -0800 (PST)
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5197 with SMTP id d9443c01a7336-2f88b37527cmr22100385ad.58.1798703503833;
        Wed, 30 Dec 2026 23:51:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7610e4ff8sm197094875ad.31.2026.12.30.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:51:43 -0800 (PST)
Date: Thu, 31 Dec 2026 15:51:37 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Message-ID: <azYJiafmeRgS7ikH@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: 2yueU8Rvq8UYedscF8iywrr5QMxPpJUb
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b360991 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ReKTXr2ZSnWCZxxklgYA:9 a=CjuIK1q_8ugA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX33riLzecKsuf
 jnHsipnBp06hX5K1qGciRMuA1khDFgkq/6qgOPZWbQcFBTfOrf3dlIZFv1UrX56rdc5i820XZXp
 hB6Vn6cxzo3vXroGzSo1bpZZ+iKTaNC89GCWfeE2DUnm4EjBfunH8f1yatMd+4UhrKLRkq5kNKE
 sUskmcaHijlwlNJswhzqOGR5i5t6fJcGJ05t29Gyu/p+X+tQyM71j0u4wG4y3WTnskN3+DaI/y/
 d12EnFAx7pQDy0A0nrZOvLlAD/sC7ip9CXjNDpuXBJbxRIJJes2LhZJc7Ao2aaTup9ckvks3Aem
 0CUkv9Lhuh9uWVqYSThbSXIENTYAH9xKmdlJwtWOKBpCA3qyUbdZLSne13hFvWazV5B4I0Jzc37
 SXfYqCWi5Yg3aJ6s/4QCtqXd/kchh6Z2xuHbdKgQffvjsQ46uim3C7WDGfeGYwVxhuZoHV9A7N+
 xEIJiRJtWKP+Y3DhniA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX5kSCXVx3Y0Dn
 M+brEVKo2X8Vi4pA5oXgMaHDWKkT8k1B/YudkqHgEANBnTvZqquQWZxh3I1Y0u0h6Bkk/3ySrwT
 2dQpRnTFh51kSNVR19RGyTG/BT2a3bw=
X-Proofpoint-ORIG-GUID: 2yueU8Rvq8UYedscF8iywrr5QMxPpJUb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310031

On Thu, Dec 31, 2026 at 11:42:40AM +0800, Shawn Guo wrote:
> Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
> framework for runtime PM"), the pin controller drops its LPASS clock
> votes whenever it is runtime idle. Its consumers being idle doesn't mean
> that its pins aren't needed: an idle SoundWire controller stops its bus
> clock, but expects the peripherals on the bus to keep their state.
> 
> On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
> data lines of the four WSA884x amplifiers are LPI pins. Once the pin
> controller has runtime suspended, the amplifiers are found reset at the
> next clock stop exit, with their device numbers lost. Enumerating them
> again doesn't always succeed, and when it fails, the speakers stay
> silent until the next reboot. Keeping the pin controller runtime active
> avoids this.
> 
> Hold a runtime PM reference from when a pin is first muxed or configured
> until the driver is removed, so that a board using LPI pins keeps the
> votes as it did before that commit, while one that doesn't use them
> can still drop them. Drop the reference from a devres action that runs
> once the pin controller and GPIO chip are unregistered, so that it is
> also dropped when probing fails after a GPIO hog was configured.
> 
> System sleep still releases the votes, as commit 55d571be69fa
> ("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep")
> forces the pin controller to suspend then. Without it, the reference
> would keep the votes held in system sleep as well.
> 
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
> Cc: stable@vger.kernel.org # 7.2.x: d4a6257af491: pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
> Cc: stable@vger.kernel.org # 7.2.x: 55d571be69fa: pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep
> Cc: stable@vger.kernel.org # 7.2.x
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Please ignore this version. I will combine with the change below into
a series to make it easier for Bartosz.

  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse [1]

Shawn

[1] https://lore.kernel.org/all/20261216131607.242430-1-shengchao.guo@oss.qualcomm.com/
