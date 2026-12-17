Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517004;
	b=I5We4/Vy1stEQw8ISbLXRoMxlXOW6k/X3qmI6VjqBhI5Es9bDbqTwVV1+d1GYe7I5qn6
	 3pVWJQjkTSS9AMaDjzxkz6BGbUbPGhh1kxdY907KvjkFLhnC1R+W18shQ4KmVm/V2KvPa
	 xdPeOvzYyyQoKEO2Ckm4/Hcp2F6JcsJE6Cx9LPa76+3KD68e+T78yfQfdALZI93SHY4X4
	 fHOtgKAufgDYFkNm2jYYHl1kbhgXl4ntZpFAhDhImURhTxI4D8GPc75vZBbw1djs3Raa6
	 8DN4urI6kRY0ZF62+B1OCiCqCPZeKUVMSF7cQdJQCqAvGrDu32CHhl+N15vGt5usc/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KOW8qe2K9/zvpwcrKU+YQBwe/sOzjOgDVcyvXu1DDF4=;
	b=YvLD4Ojufb+gW41IFNgPhvSvnQZ6ihkxUvT0G5LIK44Xujy951NyQny7nJTYGjOOzmbt
	 Hwsro0fZwJkO8jmvYQLl+8YAkcgjR9JB8pAbW728LVL+vxrK10lJoYaXHpCncHNdlt2ZJ
	 aLks4j67F7AfNinKgWlOwrkUe1CY/3nnhhzRYNb+aac4LYlt6cBDkzn2+PNEJKGBM7v+R
	 8ZuX+Q1Ja+EnDQueQmWtU8Vq1Te3GyuUEzCvSQGcnHfq2BExVRKTd55DnL6UxqiWXWpqG
	 59TDfIa8p0hKeR9bSr3AYaA4VvIi/a9xtHLl/6UDvrC5AxCk/yDEj4ICUlvNZe2QRQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vtfk8fLK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c4vK59xO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C6C606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C6C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vtfk8fLK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c4vK59xO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBRGY61024050
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KOW8qe2K9/zvpwcrKU+YQBwe
	/sOzjOgDVcyvXu1DDF4=; b=Vtfk8fLKKwsFZPYhB40wvecbmybpo2VUJxKoi9PR
	IpaLtqDlZ09skYkH6nJqtRpumGPFXxotIquBslOtl3TyDCgyg/zu+nxPM0gDY4WI
	1NUCzosFwtSdnB1r9ddZU7/p7MuIexdPbli805oqrvj1aw57FBsl7ZifgX6+AfeE
	+eU9NO1IGH2MmwEmFBDAzfJ7qT3gw+TEh26+Whvpx/mlWJ62NYe5ep4M0tVEbf+X
	77eCts5b5nmYLYqZzHMzVPIS+WDo4x77lJFOrD8jCKcsaa6JtQo18uZdgHRsIhkk
	5QVTzBoywje+3dVca2k5t6HA68mpKXY3wD4BTcE0ialtxQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3y9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:16:42 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d27e34c97dso45080137.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517002; x=1798121802; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KOW8qe2K9/zvpwcrKU+YQBwe/sOzjOgDVcyvXu1DDF4=;
        b=c4vK59xOfyu2CZFIunIKFZC48K7uvdYMGMSqnFEQZKZTLsO9jbhlR9Mn0gx5W2c3dX
         VPIfMtqyzTD9jhz13fIYnazkhDm+6hYbjcb15pRiowaBmc6BqZLFNa/mq2VY3H/TT5Cr
         miMG8YpUgQwk5iFZ70R1lbqw4nH+yIbJc8Ao2KjsVUZ+02Lfxp16f6WtGMguvYk/F6f2
         wD6ziMXun1kD8NmmilsIGxjZGQCZrNs6YJEUwHLZtm/xZTsM3cDh4l4TcOlda+bSBWwL
         XpCj8dli+YQTKQfLu3BnOIHYrac+Yx7qtjKaYaAN/J2JWiarfzltwVOKHUZ/ZMv6SmDL
         1JDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517002; x=1798121802;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOW8qe2K9/zvpwcrKU+YQBwe/sOzjOgDVcyvXu1DDF4=;
        b=QqpyZjXZtr/Oy+9b3gT5wtv/3qeMSA9AkmxO4NmCy2ZeVMaOKLUg6dEjtQ9+j91Cc6
         7iXwcUl8GT35deuNt+4LSulTIBJD3FjG19DbUxVVfBnA5fNxEOdKYEkfKAijEDxh5Myx
         G3PZlhM+4zDYkMfYYx3vrdmKYWxrFmVx4NfM7l2ymJ2gbjpgldh2fjNEWsg0Q96jXYon
         wtpoUSOxFW+TxwyaDvoWBqbZXQN8Qw/8IIu0smfqoK2FzGuixzPmg69jz1kky0lZHodP
         Vvn0X44gU2uZcgzHnli/k5K5m594/2JsQa0E8CeTwm+Xh6U8jSbrVMUk/iqeLLeb7vvJ
         tvMg==
X-Forwarded-Encrypted: i=1; AL+hErFVvP4zHn/ggsmeJ/+7R8Jhp3bI0VAeFA9OuX54817Z6WQuK9XenCTQ+q2GjT9/t/VgQdBkFePV656yLrlD@vger.kernel.org
X-Gm-Message-State: AB4q+uHBwjHFDl/MnNX1AeBfhi7jDCj/QEcABt0KC1V7r9fPA4zHnkTg
	BaTK/JDkaPlI8ElIEEuvrL4Est0eRypSisHz0XcAFreIUklnWFPwd11UiXEw6jDlEG6B77mo6+H
	P8O3GrP9TPp+cIIFWMDwcLQYnqGaFi+JsZpdMQZokKNbDpin91ZJSA7RBRtzlNNkUms8r
X-Gm-Gg: AZFdTZc3cgnKJvqcubzBnQdGUEqO3mZDuSVddyN14eJ+YBiZBIDeVPKbvgT8BNdyBZD
	H9Rs6CPZgr6NTnqj0cVQXuxRLY0K5VwNiKo6ILUMkb/rn8QiYyHH+wUiL1O35wXaEhxC64HfGxk
	Ssn3bzm/e0vIXnXr2tSF03unUFbyqBmZHte82VbYVLIGhNEugaGlhtH7eAFPHXwMVvY6Jnh+g13
	gPJegui3zo79Bnc2/QFxcjmJTBaCXa6VBa8Sfv+WPzTVY6e1b5hknRz6ijQdZirJZW/jD3exRCW
	ZbvoRa9PaYNLPhv7P/cYx/SuUwBRzzNRCQeEzClLIYIr79jtvFz5V5GPUvv4EJZKl29Wsw0+L+9
	9DhLo6XMTiovE4+b+q7+bbwS95KV7exSAjeRC5WyBG4/84/6Bus17Ibnlw3AMzQzMUU1s3EY0ay
	3y
X-Received: by 2002:a67:e709:0:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7dd6c1b03f0mr468032137.7.1797517000996;
        Thu, 17 Dec 2026 06:16:40 -0800 (PST)
X-Received: by 2002:a67:e709:0:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7dd6c1b03f0mr467917137.7.1797517000178;
        Thu, 17 Dec 2026 06:16:40 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm258154755e9.10.2026.12.17.06.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:16:39 -0800 (PST)
Date: Thu, 17 Dec 2026 16:16:38 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 06/14] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
Message-ID: <uznku6uff2c7amu2bmy4ig6xb52ugbjh7hz2wuks3ycjjs6dnw@glplo4rlgqc4>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 4D0utYE2bwcxhcW2t3gcg-h0GWBKVMTe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX9UVayNyjCYLT
 WiNW2ZMklD0MusIy4duBvP0BPihKiZ+qTmgDMDY0q4FD4C5JAT4HXxA4X61HKrUomFwOVbv3aPO
 KgdanbCAZPzDDb2usivBOJ1i52TqbV5OZxoLTF4fhhE1mIUhP8t9eQtF9O2+ZZ8wTtL+ecXC8WC
 CPFS1wPrQmyEzvxRmZr5PwK6nGEkqnfDJihSHSL9RkqOgDnb1H4YErAmyLduoNf2vvFGVuf2ZPK
 YDCvti/fOdjGtN94fLcvBgzAoHbF6Hs0uWizhzCKcD+iR7zkYvAbsHzacMTzGo3LlBymrTvTBq8
 vR7SA5NG4C8RYIfusM8tVKbK9iJ4L3jxUlsaRCS0/y1yGwY9HIxdw+/xGd3Hk+qFFRDA97QttoN
 4k06lloiP+CfdSw4XVcurSsZgtaPIOk0AgAMFuJhxApwFHNHw7Yo2Tv0QnitryNSpIGK9icfqVr
 JhQjVjsQAu6Qyw6H4ig==
X-Proofpoint-GUID: 4D0utYE2bwcxhcW2t3gcg-h0GWBKVMTe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXyjl+zHrsiZ9O
 6ulGfH3cdxBC+Hi/fTYG1iLVGc4l+2r+WSIxjYMV4hWu3xR4j9L65+J0bJxm5Y199NpWPwnexFb
 1c5StZiCInX+malUYBTMZluCMstni8s=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23eecb cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=_BKhPYrBdyKleTogyrAA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 26-12-15 19:14:44, Dmitry Baryshkov wrote:
> RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
> GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
> drops the override enable that was set just before it, and since the
> switch to FIELD_PREP() the equalization value is also programmed one
> bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
> override disabled.
> 
> TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
> for a field at [13:7]. It is harmless as the amplitude at [6:0] is
> written afterwards, but fix it along with the RX_EQ one and use
> FIELD_PREP() for both.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
