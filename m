Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222639;
	b=Jy3YKjH27pg3lROhxLHEpxe6MUQBL088SPINOqNI0S1ZZsq6Ki1ve+M20eZdDB7xxwMc
	 q5pFJAC5tru4gU9HwESblEAtiqt4qKAhO3W5ugBqlupMQ1Zyt1Owq9y/NIG9mCqFgW2ZL
	 5Lu87FKvvhXQX237JOlQe5swjGyryuKJyGfao6srDkqpAAw67v/pOKXIGwvn2vHCh9uCK
	 YQWmYY2a1EEcoGsLO2Nyo2eDjJlaGy+UCVQHf9IUGT/uE0QjJsQXtPvaEEkiL6Nr5Rd79
	 R7mvtKkAmvj6hnXnEJIO6nE2LgeL9O8zxmQoYQVpgjcTGLsn2CYnlkzsdXNYsKSi9lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
	b=EISxBaS81otBHN3+pMc1x3nifWqVQe60I4CAPNwgq6/GmofhlP/7bbPubuSYmWXnjka/
	 XXsaG+IV1cpUQxTf35S5Hnx60QE3hjONTkWVKh9GRN73B0lsLKEz7PmslNlgSjEAT2Z9M
	 +VaWT3lOvkdddrXjfJaL3nc5jhjCqm1NK/1fnA4+xS2vkIXbwrRua1hiAeP9ygXbFrGHt
	 k7poYFUECaHkgXezI9EAIPST+XdSdht1CH1l0lCJOl7MiCZkzWTGtOawiJHEZHkDWBxGB
	 gbOObZI/38HASA9t5vRK44ICiqAcOPF6tt3UP6Kc9wfKfgh18c5kRWKoUIW/nQpk08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8080606A320
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8080606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1OEL2519567
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpdU6S6PJOEkYJGlSH9laCbO
	vYCWOt16RLRxlhAY3FI=; b=bUXGkbjk9e6GxZZPD7jncb+i61poekiUWnhokTD/
	jo/Z8E3mFVK10h4HiUkTVjTmZ2ZhOZ2BQ0nR/8nq5CI/x4u0Ml3UoExxs0FmcvAt
	IuWaWnb1aNqRUYXk3d5CrMWdzrt00Tsms/jjwS1bcNYieeN8ncUGYVQNWOeY6tJd
	XWReUwAHyNwkHwPJCpXHXsELD+0GOksiTa1A1IKJdWlSjPf7CFxOde8eX6EPPPRQ
	JglVPEAvSVELY50fzVVKKlKIQpMTFBVVowToGkOkx0CEE9YbRLnnyIItOrWurkGS
	o0YtUhz9MWPChQw5CGPBySv+ESw8ti64s69JJShsc1jemg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v1ah9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso632278685a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222637; x=1798827437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=aGwEGPI97c9w8jdBG1g3cbyK/J3gnW2af5tU7gpfoMTKfpGdQ7+jG8iom6jG9EO2EW
         2OgvmGOdYRxbIgJ47pJ9dPZXpl0S8RzCSxdsWRge0Bbx37LVq8j9tQk+L2jcghkRwbGT
         L6ol8ubP5wLb8DxZu1ORALGz1BmdJeTSab8ux641nONDwgTYSZCakkiRdWxoSybMdVwg
         WzQ7ehuMwI0n+EecRYD6G+rgjTrhasfzuubw/cp0T5avM+CGtrlQxwINjnNjjxUxlsgW
         hLqOnGpO35oMxgQcNLhNwe9xWwZZTx3QZwHAyXauhsQATT87mCZdoKqrVrK9XXxoQy6g
         TMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222637; x=1798827437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=jRHgBEi+L2n5p3Pl6yVBkIZp7stATv4UySia4Mh+T3hQKDCqoNxbZMhTrUIchkinUx
         1jMgSLb8riBdnJuvds2TMjD1aFnBoDGxpNbSV1cFfJnqtawYvxMhbLBpN+dDmK5gjApY
         2Kx0DWcu9/94eIykiF6ja+OOKG07JO2CwWxylxJynoqvv6xygrkAMljfATqSj2x+UWim
         Ttm0gjvCjyKPSWfKK08HNn6Dfi3xhEUK4DzF3W+uj+LrNVqiFEdAqWCE3jbwpzWOM5q4
         JoiIjZg5NWU1Gkush2p9xxiUIvSrc4QubCdg9MOgnFGwAPxa7z8ideJpg3WoGdzXPEj2
         fpOg==
X-Forwarded-Encrypted: i=1; AL+hErGsE1DgR9BR+RInWIoH+uAxSzjW8ouortjXThT70xf1nCNUMrK50yyijsBiSH66smfXU7TI3Vy+7O5TypXf@vger.kernel.org
X-Gm-Message-State: AB4q+uFVtH6qIVRg9qPxqwFvrbAgXuMnvdZq1KrZfpW+Tii4JhBwXQiV
	wiyG707WvhLSzXSHz9oB63gwhc5r6pfqzyAasA6vTdFIO3y0ontAeurQEIYrPvM1okBEfrO60lG
	nAlP665TkWQ20hrUeQgX07qqgbGQykkuUi7Kf1P3TlLFot/PqofMqwEFm5/s5tgM+Z9qC
X-Gm-Gg: AZFdTZf1LYdYNqYue6h+ofOOvcob8I1m+rrTO8fZjoLioqSUT49SkFukZ73u0HqUjT/
	9DjDKaOtMOTaHZqp3frXc3RF4QxqAcnAHWxra+F6pqoV1oa3Dk3yYQSHy/mJdvSTLw58Ikj29qX
	cFDLjzxtU/80Em4cjy/DfsP1VfO34rF1gbBvsBfkXg7GGDOnvdW1hrMm5DytvNtGM3+uYi+eV/2
	A+AELwTCS2Hti1i4lNafO5bxmZI4bdHslMuWqZ4N4YPZrczHPrTHUTbwtBdV/SWzTsSEogtZQS/
	UXXrSM3qtBn/dmrodbGW++FqRFcoKdnc/yAtL9L98vYe0AGlqweWNbfIrnnfYZc53qeVhNfdQZ8
	f4e97MZxm98jNHflz/qFC3OZYbte6tb4kuIBucTaq+7sCCVbPR0G9Gv9XObaq2cUlibxE8vH6yJ
	diWka08+S30nDNs9oYcVzjDEVZDuuocZR4Gmzxy1FCGBzAQF+zi2OoGlPJY6d9RE27adf6BCoF
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343812385a.44.1798222636892;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343810185a.44.1798222636480;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5af6b5226sm1930836e87.4.2026.12.25.10.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:14 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <wlxorady6gxruwvfnbxw4qosoyuaphnjbyaprl5gtxskgsfazh@gfwiiorcj37b>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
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
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX4WRu2NobQt+I
 VIzU2mzpxmqaOtkc5q8f5UHzdNCX40JHNU3LEY6ZVRCwzap9wGSoUm7dG/nwqqhXByqduiEnr7b
 HWLLrj2E/GKZnC+piB7O0IAlxjId2LQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX7d++M58z3YIV
 El9emXYbtPBXgJGpXa7uPeW4kaqExiY3HpsAABQTSXTDtItUjQVc0j+ffW30ySfm/IXDwNNMCnB
 cXkBqnNM43W+s+Z1+23+3LWoSMAa1WXMr9kW8PdgtYcGznhFhi0NR7oZPgTUOinNDEx4DSxH1uz
 fG5tu0xVMcad+KLrb3cVmBiDSAXuF/+PMl5ovL9vA8gZCzjr30cmUEJ9eX63lPuEqH6L0/6jbxy
 VvfBA/U5TNGTmCOYr2UgEYVG8qUXd2bzE0ZOOdLgjVRe6rhgVIYkKawBq2uyqjhyCWOASfT57y3
 LnkfcygeX1fkBkt8bE6v4L5NSWD+Y5/w9BAc00MpGrJpjNir4Ca0vqeyBwYGj66SpM2jzcp09r5
 vl1MtaIhK0i1c/v+ky2ia8Fbzwkk/6RB4R6ZG0gGKoubJ1qSpc2WSJDVSNOoTgJtctL0pxBtJu2
 oby2tOMm+RzbEdeFSPw==
X-Proofpoint-ORIG-GUID: Ny9Btt5dg5AronHHWubhZBqfFcb-A5LW
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2eb32d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=XvO8aFJbgqLWlLhfcPgA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Ny9Btt5dg5AronHHWubhZBqfFcb-A5LW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:07AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> > but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> > corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> > scales the rail, the top corner can ask for more than the regulator
> > allows.
> > 
> > Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> This belongs in pro.dtsi instead

SG is another name for pro. I'll check if it should be squashed.

-- 
With best wishes
Dmitry
