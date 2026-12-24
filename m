Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121305;
	b=uEbBucWpXmWbGvrO957i2Shf0jGMfb2oZYVmkSkINJdr4rZi0w9OZejwVdBJ5CGhKlW7
	 7pf/r3O27hE6IdnMNJ+8ILaBF4//5M/PKLrHDGKoxvdEfOvCTmcVd6Mmx4AYjMzvKgUww
	 BzdjUyFY+kPmkpYk4ZvXgncQQ8KrqvL1JdLKW2IQsLud14zUm5NpjgrdR8vHw44rzSslJ
	 0bdc2h2yqL3PNZ5K2R2nFtQ3EmS5+xAwOjsKEI+SXjsItodeu1krv8aQpIJks/nOtndxR
	 +ow+fs8OFlIEIdcvMttKQqNevVUPmiX0y2+uFZw5JBvsqRVH9cMvG8wJGNIvKbPdF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
	b=uAyrorteLoElwijYPEcS5eNwoO2Yt4VVFX0BTHUTJ8rhlCnxQrh99Jo9M+H/yBnKXVK8
	 K0Yj+y84yyrDi3hijprSH3/ckVoyIT+e5lHAXby5m95CxYKlfJbayDg7sC+d6DUUMQWvv
	 tiTj9v01nZAVbuitTvosgpDWJBuGyU5K9M+N/H9e4HQJ6sANdt5e0w3Z/G51TaGaWcFPj
	 R9kGm3n25c5DqvgHkp3R+l3RA0KvBW4rLXBj2chFbtWXykOfXcrvNSXW6TvJ29U9RZ2EJ
	 2h2Zu3aZJXvZLa0Kf7OaRwLDegtih3eGb0Ap+dVF03b8xyflN8IbVboxpCqCiA2cXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4B6606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3jRa1282533
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PRK3mmVUUS/znVl/waWgxjmI
	9h7/B/YbSd3390pSIc4=; b=AuMU2xovzJw8v4ZkEbj7ZWbPVWOzUz+enmKoKGOa
	JSkTs3Z7y26loVnT0wGdIWcqD7SNxcG3Xa+igccsuIgeNkDT9bBt3rZeoCXTGlNn
	ekolobsTTC0HVWoPan76f6V7xpiw51sHyWrPct0Y1O2o+qs7f8auo3IO51YbFvxm
	xjyNABWEtlZ6C/c04nft65JVCnyJ2LA+WBIs1v99hQrF1GXekl9Ox0YHR6iBnS0k
	3mRzm1yWchAbZYcZFOrxqmBXiCE2BDw+wVkxR7MB+qXdLv7u6t6oFT89768IAqqK
	D6VOhZ5hSa7l9C3zvn6rQhDTEtsuHY0X744bQIgZ8AjvBg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w8egm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:08:23 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7b206156cc6so1667715137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121303; x=1798726103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=BLh7n+eH8/04MwBeVxKxYOcucNamqoKzHZnuAe2OeRszR2u6HTXA8Ai/Jhu8Ih/rTr
         vBa6A6AVHfDGQtB1/bZnQMc3SgWpqZzTCsJy+InAAIOXWJyQ2k7RmCn+A6MtkP7Kjr7G
         /SaJOTYXuG64e++gLKREmvRugKxAS7uZoy2rWR5HnXQK31askeSlrlcFbX8Rk4a6Dsw8
         clqatmn3Baexpel4F1xKFIsc4BSjxM1ai/A1QwJ4m00yaFCZFivH20yWrqGnTb6Bz9dq
         PQh4KAzC1rCjhLq8GTAPmiJLODNL95m5c39qZ2IVgquV4a3KTKSoRJoB1GKn1eKBk+qS
         bFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121303; x=1798726103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=0ASjfa9O1rN8KRmnAt4UxjhEenTLYhMopUGoBbvoA9HRnbn5rl35kv2/hYmNMSmonG
         VPeEVNGv6Tsci/N4lE3FzqkI2qGJHtwt0Q9LprEE3VT0UCBenA32M7wuRpBfeo96gaS+
         tFn6qWOSSNnYP9zO4ZVoRAYg3rC/hji1uUVewRSH3KGp0FjahznNWpGboayk5FkFGtyL
         VV2qGnUS2r+GC4/kMoeNkTi35vm6XueKpqI/1iD9saiskQKH2EhjqoMt5uhD9Ey0xEcv
         YSV3yshZRN089JQ6kpv9oKDmgK3QfYSSn1qUiDqQEXDJ0hQaNaLjw+3xxDuKkm0NKbRk
         ++Eg==
X-Forwarded-Encrypted: i=1; AL+hErECnA9jdB6LCOLtkigARGboax2hzKDYDdSJ2z/Jn38exzYTEx7I96MeHjzFHaAfauWVc9QeUsRTtj9yV8xg@vger.kernel.org
X-Gm-Message-State: AB4q+uFsD7JEmNd8kcvTwxA6eeZGmvJlWTBime1gnVsVhxg7o6aqHMtL
	eq6epHRdcIeTUDjxWEp81ZlnhyrhzlrzW3HfZ4zNf8wHIKlIDu9aQMaUs0GoiZcCMUkZKYaWNT2
	IT1X6/JzfszVvtmXBtuwC8GqG6wgTAFIA8905wp0i9PizNlwONOOE4BS5vVMcqeZ3c5/6
X-Gm-Gg: AZFdTZfpfcPAqcbhrxvponv104quglx6fNGSVHByzzxmKW4NONMrRlpVEFfFZ26vVO7
	x8zZyT07MmYN4GZtRoBsCGKcaxT7Mb5YJbjphQVUFhB0F9FlCBaymv4B1srfeFIG384CaZVMK9M
	4kKyH26q6u2ssImBIVW0qq0gYLcUyLW53sV9mHuHqlp+Vto1iq0M20xy6F0Bxs87ZTKzyhMJx1f
	Ss+9fTK+RO371H3lQ6vgMBT3BQ3CNo66wnT1U31T/3241q75ahnx6jKxMqGylshuY9K7gQuVA/v
	FvAGDqhJkI8ch442CS+EQC+CElKsl2Cc/5aalx//f78bN3k8xMSn4SmsU4ly+TzE6nupkrUBFqR
	hioa4aZvpNNnMezTiGr+fQYwvbOWAmUJ1mJnu6Mb+vcFBt80EbejRZgqvBwZ5wofuCATPaXxOI7
	21
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688727137.15.1798121303133;
        Thu, 24 Dec 2026 06:08:23 -0800 (PST)
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688705137.15.1798121302585;
        Thu, 24 Dec 2026 06:08:22 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm450144785e9.0.2026.12.24.06.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:21 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:20 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
Message-ID: <oe2fdsmxoj7lr4bmjers536g7qgvtjyzq3kmqwp4rhz5qjv7zu@sto26y5vk2vz>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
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
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: -BcFplaph-G4KxeCznCVca2vI7MaT9VQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX4iJk4396+bd3
 oWXNnqVANTSLnQTnxDWaSXneGU7HzuLuaJODKEIHeLW+8WetS7z+EeE2LGpH49zmtus1DkGyuHG
 S+4x4RC8Ezvy+7NxER2Dcp4OIeVFhns=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXy5hlJBDAMqvU
 UNWHMj6M446YCyUmw++MB4rRHQPnsraYYQYig5EzkqgPE/CTWBDYfLdNz18oUbi9IP/nxp1hNEa
 m93xNipLMMCAjJ5tBMdSI8tm4BUgVRX1QNH6hb1BBnqZ0sYa+QLT9XQp/wz91quDQgbOdrhHTlB
 rw5eOaH+KV/RyoLTU6SEgFJtlEopADPdh3U7skffI97ioAxMdyQpHygJx7xnuUOCED4euUvTle6
 rf/tagpakOUidsyjX8YoWApcj2RFI0kiJQ82C9JchbYCWDq4w4xOz+HfrCu3nd40Viz/2DGPtDa
 FSHotHZ9OY7aHrVGcw/k1V+URQ8rdJw2omUVPex293QaWIC/IBGajzdsf1uhrjC5JQXmp2HjUhL
 CidzTswM7ljOtEmWHHaZrWEMTnk9TBsv8hvbMgx1dao3Z2fKK5Tx1PRiTQF2u+XBWOV5KYDciXo
 EgDYIojpswxONhwPvOg==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2d2757 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: -BcFplaph-G4KxeCznCVca2vI7MaT9VQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056

On 26-12-02 17:59:53, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
