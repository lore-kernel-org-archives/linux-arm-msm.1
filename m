Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563136;
	b=Fcf7Ev2L48rVPvis9LcVJwdxyf2g7IxbhEcoYdG/GY7oGxEqJ78Lme3hqW7vVVmqlsKm
	 e1IEXhwyRgJvctapEneImMSkeG3hPtoaad5VcdIgT9ZCTSrMAHoV7bgEPcqa6TNonEuoP
	 igeP6KheE0Sp2Ema/Njg5bD9WZd7sbv2T+6m8a/yIhWYaLyZ+LgzhxdslUMQidHvgMOfJ
	 5cgUTexDXfD3aeIA54dAzw5POgZBXg9sN2X87HUdLRFeFPfXWxQl+OAT8oyxTTxwgjl3P
	 y0eyBu5FYKFozX0IKUZnFZi7PCagY6kz9LBQFFDfBsrBM9M+rb7NPsyE5Q95dhuIiaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
	b=V0qBTun0djWQ4YTvuo7Fk+GMbfx0tCLCU8SDrqy6hMWX5MNUc7gDWC8KPudPXd+4BJza
	 4q/DkU+ODYro8GBE6r+9An9RZmTWtv1yriJDPZUq69NBhyKPVGz/oe9ZpztieDIB+rdTm
	 Zc3i8nDRg189ANidFi9rc/0CajdnTnjjXUyifgJmJ+NEYyQ2uxDFSp+1eYqkaeB4XEFOU
	 9dnAV7uGkU9e+TKmUReHKuDOAylDpNZBJ8ehGqNU9YzPy8cMLXRljZPZHLkESR7mLp8zK
	 CwU0Mq24P3+bjVejp2UIvOhgLiw9bviI1A7VjiD0JTDoFPohYE5BcSiaKh/gq5VbMGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YL6FNnOg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397FA606A686
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 397FA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YL6FNnOg
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNto2N3032530
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4ZIVyzu7vZKXVl9Qo6E8GPEJ
	fAazA7ZFzLQDg8iL03w=; b=DU7YBUFLB19c0slZ2UrkEDP3W33KFFU++BisJe3g
	g4jfG8WThmgX7/ZT43sFwi88nzP0wA/NAsvHu3OY3kESDFh/q4jGGZrWrdSZBNhz
	ljylUN6AYjDH0kvtPWKOpHsG8h16kCCupcKFJqqfHUt7/fW5mL7GCanTAtkNM82h
	Lbc/ByUFVuweWPujpLOqeCOZRSOm9hO3p9Ggl0Ibx6g5uAc6t0chZ4DzxlR7JpHa
	rVYvsl6GA4darKFh6O+A0Vc/nDRlsF1NvE2psBFyPDwUPJDTpcxanNlRhPl8gSKi
	y9sOU4eBH6bQVArHGe/d0JuVIT6PkydY12kYtKoPVCEvxQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvem3ea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:05:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so184536685a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563134; x=1798167934; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
        b=YL6FNnOgtobZK+NPkV47yWswcQu6jA/fIb+g1ttdNNS+okAnBHHW0TVJBRjx8vuejg
         JrB3PWxAMOcyKdGSajGyP0vCUHNOzxox4JFznA/ZFr7UFMSeKcxMJ+8Du4c/l4bqKFkq
         VvKbIZyNvJQiesaKebb9R+bkTA2wqlYfNydH3OVzbp8PlDBH+evpf47A+4+hr6WkHLQH
         SmmmOpQ1EZR5AS8UbacpFs2tf/MMmnn8zFq1UvjyVe25oqkiJTOHPcTv7a9u5WsT+psB
         5Tj5pq00XiZftjXktYC+rBcAxggDKflwMRTnxO51kT/sSzcIMDFD8BPIeoNQF5a+mqni
         SxDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563134; x=1798167934;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
        b=Sr0IR/P5/B2I3iSiGa/ZQdQy5EfjS5kWBcRcjnE5s4WRVgfcX4bTJMf8C7KhLtOond
         M3cEAhoeBduXpWdQf2hFqumt9Q5U8tuV2lm5saPLRpoYDXfq9IJoJN2RZPowZb+yCbo5
         HLWCldBVjQiMbdkhM52VedYD2RuLqsy08Vfjc9hEV17WPDVtbpV5g+5BzH032kQFbkex
         pywOfnnwp3vbqRgV55YrF/Rl7kf9JBn9AHLDN7xlj/bkY5yhFywlsDG5oCAgLGch4MdE
         N301YMm4Yii3dBJcc3IpOjBHQ/db0CEGYPqIkn2zKdOwEAWhWLJx8AEt71/LVqr/tKx+
         qaGQ==
X-Forwarded-Encrypted: i=1; AL+hErGAcmI7lq6I0Enk4ZMC1IkZFta4hEDfJ0xvEvQ6LEUIeKWLSXJCTDjnZfObMip3bhGWhSwsHOuzrnQ/He78@vger.kernel.org
X-Gm-Message-State: AB4q+uGxemjKJ062z7+NegivbrrgkDTwQD5graxkNR9ZyD0hzhF5uWwC
	F3QAxaW+R8xvYJ/vdJ/Fdx53prMZdKUfWx25XjlRFA0sZKYIAK+Ug5pS59rztu7LXR0iI3ABGsM
	De6vtyZYjmOJLY+g83Vfs7NRJa/UGNeSI2AnpxtdVil2jT6D0S1GgQdXYIYUGNnSC/6X5
X-Gm-Gg: AZFdTZfA7IzDRPGEDfoA6GnvwHe59+WBL6WIFKUCrkq4+gU2gUiLHfhnKvemCnQMJOw
	paA6vEtfLXb9GLrXOL9jl77qq7abDJDHTtWdrftI5/nqG99t/1GJfzmsPHaTwUeXa9gVh1yS/at
	D2H4E3DWZaFcNUeRn7u2M03OeHgXY0jxog71YJSrevoUIh6XDYMAeLRPS6iY0UdrnfswPkOLSio
	RYNZlsvcLygwmH9h8JVzzs5hKI9JhEcC8T0T/ZkjrA+I9AcTtM7cDN2Aof+d4K+1oExPxtZG4QM
	EOgN1UcN/697UZKAo/iaxeqsJN/0dQIEZslkZKXz2pJHd0mT1mMuMNmWhuaR7JPKZ4hLC7BwcJK
	yODKVzDBVPnaAhYoyMU9lDwprhVWMfFOtt5HEvYuSVe7eNzLFTSWyX+9+Mbeh1tLNUYaW5ebbNI
	2PVCGZaEtlCUxUPfK/LnArEaeAARPN5vCRqCE/lrx2jiTMoM3y3NgJ9KkRhJaD0+4ZQIu8nuYw
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id af79cd13be357-94f12f83ee3mr578813785a.79.1797563134257;
        Thu, 17 Dec 2026 19:05:34 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id af79cd13be357-94f12f83ee3mr578809385a.79.1797563133701;
        Thu, 17 Dec 2026 19:05:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc43bd1281sm4910761fa.31.2026.12.17.19.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:05:31 -0800 (PST)
Date: Fri, 18 Dec 2026 05:05:28 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <aySi-B5VE4TuSU1M@umbar.lan>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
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
In-Reply-To: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX4f6umsJncyXm
 1df8tiPjtz0f8Xn0QB2aJBFGM8+5uxl8kHTdNG/znMSavIP8GOu8Xz9DxQbGi62hIuczrqg1mm6
 uECYnZi5NNYzNdKn37S0zoA6SskGF44=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX9ouB8oWx3ivp
 KIJfCgF8lDCRLicyXLcFsuhYzcxqBLP61OntgHxK+OAfQ/FI3UtE+rmPvEfvHXAOE+Lm9zEinNY
 JgvoFGx89AnaCxdaNX2lCAEiH+ycj3Nl9dJMxCvYSFjDSdfFZJJJ1FMVr5CXRnulNt2R13Lm1bl
 KEWeB1P9H93Co8Q9HRQYY+jmV1IzgbJyZ5SLrOv0/Vhha5tf3eZN2DWdpwmZyeX8lr73cxN14IQ
 SDH5SmnQYYGsRibYw542o1goeSb4tj0QrHd4MK1obe9UGdoC0QUzcVBKYUd0MDUVmH4lfdk44+9
 BbVNlQm3j6mwkHb90/xyO5roBsieZ2h2xzc7SKbqyq8XNdsFazTbP2jFnWvHltTjXTn0JlW7xIR
 JzOTb22zgEoTq7bNrxbQt0H7nnc1P6KGUcweBf8qgenA4KxGU67hoJ1qXJZZl/GRViKEy81VQkH
 JthzggVVOoT0uR+NFnA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24a2ff cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VlkEdRcKNTlNkFRgawkA:9
 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 94r5kbtB4zRFw9GAPcMW9SzOokbenOq_
X-Proofpoint-ORIG-GUID: 94r5kbtB4zRFw9GAPcMW9SzOokbenOq_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > The short-circuit handler is meant to restart the module up to ten
> > > times within a second and keep the outputs off after that. However the
> > > window start is moved to the time of every fault, so the handler only
> > > looks at the gap since the previous fault: occasional faults coming
> > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > and eventually turn the outputs off for good. On top of that the limit
> > > is checked with a '>' before the counter is incremented, allowing
> > > eleven restarts.
> > > 
> > > Start the window at the first fault only and stop at ten restarts.
> > 
> > This looks like a random fix that's mixed in with this series for some
> > reason, is there a dependency I'm missing?
> 
> Sorry for the confusion. The LCDB is used by this panel and it was a
> part of the series. You merged the version from v2, but later I checked
> the Sashiko comment and implemented the fix. I have been testing it with
> this panel, so for me it was easier to post it as a part of the series.
> If you prefer, I can send it separately.

And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
need to send another iteration.

-- 
With best wishes
Dmitry
