Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335918;
	b=LfbdZ83zEUXVT1rzknAJW2JMse/C+PbvRcZWlwka/Wlt9JbucwO+zFkpS29/jpGIh0J7
	 oszJPOHA8EeX6RdAxWbzcJo+x81VRIBaGI1Muq32LCDGfF4uLAOukNorzp2qghADMDKNR
	 fX6y2bhuVoctBsKZuVlJrJlsuaY0DTxOwX71PQPAhpW3EW6F3iSgFRcqWlYOEsf+1cY//
	 3nTzVLSS7wq86Npjf4ln5CFyfa1t5i3u3DxwZ2qvLMewbOeSc2dIMZo9sFv+kVlAtHEfv
	 0AOqgaK7HFSjHtzZrtzen41pEeffWLrq7PpH7b/hfFBlrbqu25lUV9ufv/szBWaaSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
	b=0tvBc0IvwOQcB5wW7FOgM1PrfkzA7zcszqJHz8VlYLYEl77H+R565kxKLbVmkQGU5VHj
	 99Rj1iYqYLpCMTad1cHLjolNs0jjI8sI5v2OEjNVyAcSO/zgk87KXKTLW/SZ7wUOtCzkX
	 oGI5yhtSRSAH4+m8EddzlvMvGsespk1Ysy00CZfBn9gLZZETBOjxIXr2sqgGzntD1pC8d
	 aio2mj2uysBW1AB2ZTcRqY7NcG2uVk3rZbOMLMLqCeaU5dvjkWakIpct5v0oFtrtoFAy9
	 pOW7DpGvb1cjpcMotw43AUw0Uz8Wf7OLwO2hRp6AGZZQi3F56JwtzuEsd/ZDArUuOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgPWHq6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aSd1GjZr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B266606A681
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B266606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgPWHq6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aSd1GjZr
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8t0FX2763027
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:58:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=n2zrFfiWPrRsFXjGbawHc2Nb
	V517YWRELsN7t06QTNM=; b=hgPWHq6sU78e7tUaRX6OwL41i4VQRt4KyQBU+uwz
	ncr5k8hXnCquRPfZKpdS4rplVA5ERJjTT5OaKrM58ZL08yf2PX/j/NuSGTNYOqPL
	qY2XwdyIOI57qV0VRkydbAVe848takCFVuZ8WT6CjeQThKsguDYZdw+VkuOko2TR
	IBugKIgxNXjqvTYVza2vEeMMEzEb2d0BrXRNK8TWyh9d+qVeIQ9TeZpKIf3rzAA3
	K/E4A0bp+xPG6GbQ26p5eCAHMsJhQMCenFjyyeEtCkmj7X2RBK3cnkYmZCuYrZ8O
	9rU/5bJyd3yrbiQSLpv5aFfvB6tx7s9482QzBtLIWLXT3w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb7h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:58:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602d358163so6719081cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335916; x=1797940716; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
        b=aSd1GjZrSnVK5c/LIoldpzJOgTwi1iig5CPzrRVfdBdwgNR2fvHPixMrDfxDz5vXlQ
         OKJAkXDwjVfnkpRcWKEqDWsAy6racnGuWUTQaU77wxPaGJOauz3FRLq5XNgl90tOM8t4
         Q765a6VGa/ehVf0ef64IO0UjY8Me4DYtUCrrcuMRX5+DTXQ0bvgSUyDCWDETVWT7F1bQ
         BbYbusDWu8BiTjJ0zQq2zsazshYMGRpYLnhL5wP7H8XCvrIadPRZqU87ZCm7xb9PiNT2
         EX4CqpV4P51qjIpaEDdvUjZYRptAEUjH4tyQgGzPKYmEbR1fGYJeZaGjNBnp9LghuM29
         7Ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335916; x=1797940716;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2zrFfiWPrRsFXjGbawHc2NbV517YWRELsN7t06QTNM=;
        b=AU+/BksOwVTtR8+QWeqWZG4pvXmvzzx/EtPz+iBxXUUkCF4lWR5ablvcqPTHUSv4ZR
         gtcJ0AI4ZQgKsvju++N2kOrQ2kR2Xm3DhDOsdRxce6Gwhqm3iC2avtHAT+d39e/+0TnR
         cW1Xd8bE+cckm9uSrAd0Hh8hmzDxduTjNz22SbyX1SUOGbCB6ewfx0oWSbQqrP0okwE4
         nRb9PfAdBq3hb+pUwzBU+urn3cQKqTyVl7VzsLbia0KVS9qmnUYsmeCGZlE5aGMVqu3Q
         HuAPQkUbMNouybAy0W3z7L/zmtS0F/84v3UblzQ2aTg3S8oSsw2HW2tmFHfKhQBMX/oM
         dR4A==
X-Forwarded-Encrypted: i=1; AL+hErF21o12n3OppC15pgBM9Nm8LVt8rcDyAqxGdJEaZzCSwFU41R9n/5jxN3HR4+DBSrPlymusmiQo9Om87g9U@vger.kernel.org
X-Gm-Message-State: AB4q+uHMqBtp+j6NMMq/MTOqSgfCIQkZTtLBTJ3UAkQexRYqfyEU2/Rg
	AvtKx1xcUA7rW+Ku6XlpewIw1f6LsKRbSbOXpIwDa/MWemosh/ZbJoPkK61wJC/oaTIsQDEfPMT
	Y585hWUbUuj/RcZRwiCsg1Z0weDSpXGtEjklwFcOojF2Z44nKrH00jVRaxZjPhCITbeO4
X-Gm-Gg: AZFdTZfy628utVJAyduMrn2ZhdyERqYOMXbjW4SEj7CdDeGgR/LPOTPBtSb6lvFLAK8
	XFkUT/W1APhqpOgrQEgsIeLw260n9iCKQZmS2NCVcvYjFZm1ob30ii/0Vu1mCrLW9QFELHGN2nL
	XuBzvf5Jxl7wMhus22vhFvy/6i4bRw4Txx7zFEdseQX03MI+jmRoClGWKFvHKLFBt/NPbYUyP1h
	Y9vH2OWz9x8XyIbcVeKn25pBWsEzpCy68+f59J9MMJ8gBc/9kHjfb7w/3JNxbzeM761P7EYNCqz
	YJ8S+LWkloqy5GiBMuvnlquk2DgLkDkI8r51qaJz9EFs1QwPrSy6rwW6hq/OxyYKD42Aoo7feDu
	I9vkZOsf+ECQlzeCMliODdvrbiwt8bgy/xA2irOb/2FkWzjRn53TS+yhbF6wDsP9weeaD5us/
X-Received: by 2002:a05:622a:14cf:b0:55f:b356:3c6e with SMTP id d75a77b69052e-55fb3563d95mr122061221cf.36.1797335916277;
        Tue, 15 Dec 2026 03:58:36 -0800 (PST)
X-Received: by 2002:a05:622a:14cf:b0:55f:b356:3c6e with SMTP id d75a77b69052e-55fb3563d95mr122060841cf.36.1797335915661;
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29591fsm3291177f8f.54.2026.12.15.03.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
Message-ID: <5r2zeopwx3glovnc545g3wwk6uzch5omwom74ymjygavbsyrss@kq6tdam6bh6i>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
 <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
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
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX7Z+fPy4RmTHl
 /EMHTG7g3xpH8nBbcH+69Ifr1ipfTSeRIrrHmrt3evmHGu1lFCJO2LGAYKC5uDrbTiUToKGOWck
 MCiEFK1IrDKfynSmtO7eIqzZFqI576A=
X-Proofpoint-GUID: X23MYr_aip3iujepsIznbwpPkh5c0rD8
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212b6d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=L4l6ovAdFBSSEn20aFIA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: X23MYr_aip3iujepsIznbwpPkh5c0rD8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX9UqQQP2rYEO8
 tDgSlQPgt8BtmfyXVplk32FOLyevWN2HHPDMbeiBFxMsVIfR3Nr9H4XZmRZl+3SubmEaR0xN9XY
 vnmRrvzz7l0AdI4Kg+STPYeMmcCqCMYhGAbLdC6BSFbuvDwFn7kmSSf8HK0CbDCHtyZthye/WMa
 7pHCJj5O6W2gHB1emfiLzjifI+9bgQzl9xBNDeSgHSumvkUF77t3rhCqeG0BEZmDqp9chAvhs0U
 DcVNO9186MSGmP50cELkvV1P+P9oTy9ofsQnarwf8pWj4xcc0bmHR50KX7yyrkGyKz9+5pVwuwF
 J6JQLUZBF52QUWncvmEOpZNg+TVfo45MjXZ1wnZZfhpD+TyCMLXSos3yCoMg5e1xYbuQrBHqXT+
 7vprwEuLny9VH2HBF2Ply91oXYsfHfltXBTkNXyuA9lWtKWrXimOZfxvhCqMZGbiWrZr5UYHkTs
 XOujIgjbGeBC4/tBA7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 26-12-15 09:47:00, Bartosz Golaszewski wrote:
> The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
> the same as qcom,nord-tcsrcc on Nord. Update the driver to match.
> 
> Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
