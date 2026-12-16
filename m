Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413693;
	b=tV7wV6NmNp1sXBOjai/8Wdzal4F3fwfCBFAGX13vd9+wIjkgeECbkWC2YUKKYRCMlfLH
	 KHqEOaY6EHLkp2q35TZ+5rbiJ6my2vDSWNDTlq326yOzc3lPyne5BLfW1PBMCFu97lgxJ
	 JUJwWYz0QOK6tsRNGDmfqG6NfCQkH0fNDCsoPTaibN4nJK82E1TwTKTwp62B5qxf3CtII
	 GJmrTampWMKaW5jfZNGdAtNrQN547KH07yd61vSlNmp6taMAPNCP7lwzyzElDjJ5aO8ye
	 bH4hfIHV5SyMQe/WQ+hHu90IC/LCCSK7GVNneMq4blKl5qxq1S9NPeWVzpFVqvNQ+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=;
	b=iKd4vHhB3Lqz1j61mXeqC6ZbWkQR0cHIV1P5HOnseBfwxl+jnmr13EYH8ZcS+OoE31qX
	 aTgVIdSbnhV2+hstVd+UBChAF7xWIaZQWzwzSnql6ISabZfQLwr8JJUixL3ynT2VZl1vU
	 l7wOJDt+v2sb+bLWhwApxEpIY3wzIDHLgwV1WER8DOWlikSd7zpnnBNfsWl9OIuckw6kR
	 aw7wErEzfk79QiRfptGnZJWQwOwdC6BG5B2hJ/BFh6UNrMd2LqnKLYkFSe80e6r1E3IoQ
	 yFVavpVPWtoqsDNP7e1CI4n0+htHZ61srsQ3Ht2qV0DrD/RAu5qb3BX5XoXR1ZBdxew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RgJZKAdP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OlpRMmul;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859D8606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RgJZKAdP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OlpRMmul
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BQuQ975296
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=; b=RgJZKAdPDb4VrXDu
	Z8oGdJ8zU/LA5e21G4XQnPdoUM0JuP87sWdKSZsprK5BZ7iZGCt58qjsvazwutj0
	g5rv0gcKtnIFROKkoDYNhKsmU6zGfSOSTRv+7YXiao/sQHPqobaQ6CUaL6CWNmbP
	03FsLixQLipavhtXvoYKz3RRTZQ/TWKbT7WGTaPKOZfTSeTfsG4ftRTldCFcVRLd
	UW8litt9u4jsecPqUveAaV+k9HYcopBg2y51KA/W1s3CxZOxtx/6jZtuTklLsQjN
	WwcLIubWS91KB1oRQFJms5+BQdqgeI2BuFs8FojtBsp+G6Yk3Gxxq1UlfIECUheq
	13Ijhw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvk177-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:34:51 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so3621601cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413691; x=1798018491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=;
        b=OlpRMmuln0M1KSVsQZXAgDERpZ1a+2avSdFdtMCD6v+WddonmO8t431ep25IExyE6A
         FktOGW9SnlHz69Bd+32rGfyMTbCWYDbmcdZhAlvfVpZpnPrdNHf9rdD7ECUViUlhSv61
         G/9q5MkV+iKdt6Ojp+QHwBRp3dzLXxKe7Lh9Zudrc+3fhoWjoVxQo9SlLwGL8NI/u98N
         gRylR/8rjmJ3wit59Lu2EDTZGwS91lbF0R/UmbWWxFsvBOzvIssrKw2l7aKP3MKRWrCZ
         sUNZ2EWjReOkheUgRkj1v5zbyXYMviF2/wtcxYGuaG9s3+57jPaS0D08Tmxjr3F+LZHP
         GWDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413691; x=1798018491;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cB71f0vk8Jj2Tng/14ttLWBPOEn+EVB++4b88MhE550=;
        b=rPtrqdBEPRaJhUGYXGwoWXzP6W0yz5C2MICahoHI1xTslZN+xiNaHD9bXC5zA4vT4w
         q6QIKCudkVqiQ+DVd6xIS3VfUmc6NEipelSZmcGrt6SnzFKV0JUSCeHY/aMyEgP1yCz+
         PnfF8AVxNLR3IFQCQQnsq0qr47pB7uEUHJrq6LiAA2w4lob0uUUd6Y09yi3xM4wzUheS
         eYS5DRLHIXiWFnwJYaqDEISlcZBCAzV+meTSOzEZgimaLlJUvi13IvBKdvKxr+i0lO0g
         RzMkNBlPNsRxKgiQDX6vTjGOY86sUz35sYIAbjLCGouHXG+B0nEMIRtPa6Ac4Xq6WFiI
         o7tg==
X-Gm-Message-State: AB4q+uGI8GFhqy8++eNNZkjjrs9Focw3AM3gm929K7sKRqQWEN09MU2G
	2a4uGT5yEOdQKn5RRJoWdrdq8LUnc4n//bCgo2TzabSIdqxBZ48BDQ//hfNGQr7qwy9K0YayCkm
	rIhWW+P8cmpavVFf4UIPbjGTKx54B6t9vXJnDfW0eQM2uwfrMp8P4SOVydV3KKHZPcx0Z
X-Gm-Gg: AZFdTZfYbJOOjUZz2uggP9d8QgM7IRpioyUR+0rRufTigUjdUij2DaxiXJ2Mf8Kg6gF
	pPdIuQvAKXmbJkzgSmy/7GKHJXwJ4OYMOIIhyaQ0D8I4CeWe5JYS/wyA2dgqoZBRp0bE29xTqb5
	D13WRYdM9gHRmLPSaIcxzANhA266l57KObTkNNdoBOKiIWJCYd5SmZ5VVykVXT348CiFDnEpD7A
	KkcyhjytOgtNd+fTPnThh+buHBjlahHsclS71zrcevexfzrwrIO6z2pcVU8EIeK/Kgq+1sQivaS
	3tnQFQg4PHxZiHoBIKTPz1v94t02/Y1tewKbnib9qLC6/1p14a6zx5LEiA2kh0WeczMoaojzwx1
	GAJ5v7ysR7o3Vt117+1JZI5K58MrBHKmN5hKskxkwx0mi/NDDXnPn41zX48uTJOQ7czkUENz78H
	x13TJpJg==
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr38509921cf.4.1797413690643;
        Wed, 16 Dec 2026 01:34:50 -0800 (PST)
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr38509601cf.4.1797413689999;
        Wed, 16 Dec 2026 01:34:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm61121366b.55.2026.12.16.01.34.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:34:49 -0800 (PST)
Message-ID: <1c05e020-d92d-49f8-8796-0e4803c6f05a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:34:46 +0100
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
Subject: Re: [PATCH v3 10/18] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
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
 <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX/m8QLOr5DnQS
 a/DBaVRTeO7GbQ4ZivPx/JbyRO97S0vt3t96HSLp7+1phLAnC5Kod+dl2BydqoORwVcUxIzWiur
 cyxIcu3joqQzOxI53JroXu1nqIugsW4=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b225b3b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=uvIoIGs-bcT02u1HiTwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: kSixaSjbTTtB57Tn65DqtAEkEhDmx4DK
X-Proofpoint-GUID: kSixaSjbTTtB57Tn65DqtAEkEhDmx4DK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX8vE14rWhnysV
 /hu/BcRoXb8Gc1bk/fbt7vrS1z4eaJXc/4jgFC73urAWvakan/S+1dsBOOzQ3+7EWDt23hsmuj7
 /ObJKFfduNcSblAXDQlWj2/kRlNpNoZvwmgcR160E/sVc8Zr4oVZzzhgWktM6co+BhcFz33KznV
 DvfuLvf5YLQThTc2nWALXz87Ivs9CRoMaLMGOWhgzvqCTaUzhI3BphB+QjBBHBwNCeCAS4CeQFJ
 PS4z3w0jEwuj/gMPYci47lRZ3sBe6b5VIHlVw7kvJCnt5dkouPzmjONgaRFkpGq9M7F+xDmXtdp
 mYDZ/wqYjFmijggiWteUQTTXeRO7Op+vd5WHO1FotHVrbeGPeYMHvtKh/CYRnOlACZMChMzCvbZ
 eTLBPWTmOwPYaXpkXaSqU2n98u57hJv4xx5BP1ZBID4lIFa9Pi+TFQvp91zGe+b/t6KPH4AlCqD
 DHvlKEheb9ornUyjfMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The XO clock is optional, but any error getting it is treated as its
> absence, including -EPROBE_DEFER. If the clock provider probes after
> the PHY, the PHY silently falls back to the configuration without the
> external reference: the HS PHY switches to the core clock, the SS PHY
> stops using the reference from the pads and fails to initialize.
> 
> Use devm_clk_get_optional() and fail the probe on errors.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
