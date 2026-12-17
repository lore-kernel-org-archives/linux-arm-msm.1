Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511496;
	b=1y6t3yW7FT+d2IMxQiudVnAnhCOR3fXK0iU7anTEdUO5TnfiNWLIfvPmTDw7xhp7ApcV
	 dCrZaU9X8psHUWpdjPr2IaFocxKUC9ysh1cmTci19CiR0NUqryBdz2vkpeArTD0NlOCln
	 +7OCgibrpnr9Myxh9E/qF7oHgkjyOlNnA4hy7eOEy+WuKWuC4YhVcoo5pm/ZphiALGwAD
	 YtPsqUFnItyl5fz1aowjKVArTdROX5oMfbxh90Hn9SPDMqmGxOg4Dc3pur60nOGlCMvNo
	 bAyZHwl7kVqkWODdlUD5KWVxWdB2qII+C4vJTxtygbjIwRdMITKTkQuo9W0rdABUtmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=;
	b=xy2o50fa4cip7XQZCdfAv5WSFQng/9W2+jKozeKNNFDb/IJ7SqmTd9zNuRtpFG4FDElH
	 +xlxveF7/d+WqJ3IyI/CRvCz59CIFuwzJhxoAkxTZaVOZceaoNFcEg3gh2kikwMqy+7l3
	 jTImR4BxVudTz4EdDuvbBzBGx8YD+vGbK3SsOPLa0UApZsOoc/dFk8G6ccUIyUo+19Drn
	 KdQzL/ldnKY3Hd/4ej+s08BNVvlunxOcHYYHbyb6r99WAyBfTYPKZpiblzVWlhar0T6w5
	 rmILUJplssO75vUUflpg5REImf+L41LialVAZkVZl6HiBtcg8kpTDQLtwSzJ6YX4tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c4Rrw+Rc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YiDekAkI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A4B606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c4Rrw+Rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YiDekAkI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQjhb1322700
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:44:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=72chPXcc3zy6Jdcntz8ryS
	XJCWgZJiDo7oxuJimUzG8=; b=c4Rrw+RcwnR2Y3/MhPLMZChmXIGllS0uIM93x0
	/e4aFRc4jq+OwAt4lO2KZVsUsINDgJQm/3QTq/ZLDoV3UnemP8OXUehSf2TGQCwU
	kgiit9WP9nhJDYkkClkmWZgPmnlOVCqlh61JGIe6LLvwA7AG6pEmmmB9USps4oux
	ephJu78mqKqe5mt2rF+ciKErfagoybhCuNcw+JB9QHYswGxmjfDTvWSAACWMnzZL
	+qdT8XCvo2Mcky960iJoXyOofcIgmblSmlo+oqh+/aP5/RFbrdph6k24IN2t/ayr
	220orzbe9x0wY4CojUNUeNcAEa6sf9pImMsj6Rmw2DPCvDvA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegqtb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:44:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7d3639f5so127881485a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797511495; x=1798116295; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=;
        b=YiDekAkIi6BHDom/kmbjX0EA/siHu1LEC/32Z2CHlTwvVDbsT3krYVfac5gHnuFGol
         10uGFpfkqx07gB+X0UoX+J3aT7aabuvA61eIc+gDbr93xqfe2WHvhoNYyJwyOGcldLch
         /jKvXcDhWUoG29RPSkcc1UdH2zUZRy0UX5tb7k3DwbiZJZzedgGFrK+2f8Ny3OLrulSc
         BzClddvjNjAh7t7SmYWHWqlxLLxkOyKFlKqW3FR9de0Lp0XVq/vIrPj4lW/6xL+saEPb
         xOwn4c3dF53Qu0FdlSG+gnsOdUye70Yqo8Gm1wAP3nre4OfHCVHpeehzpcGFI5LDWApl
         0OGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511495; x=1798116295;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=72chPXcc3zy6Jdcntz8rySXJCWgZJiDo7oxuJimUzG8=;
        b=YohwY7E4T1yfWkrRqzVph9rHukeXANxTapvu4IoSj2VFuqdIruzb3iQ8EGzJbISlxx
         A84fw3lvAGDm0tdYCaP9nRJk6Ul7V+uPq5yh0BWh48eL2W7Z1SMztH+1uxIZWrhu/MBB
         RowLW2mp533A221RwAlDxRBWCi5fnEu0HT0ClyGXV8mrJfAy+4NTFPa3dkiVI98YA5sM
         ec9B0klOUa7tAKXzgCcBGlbm2rN7MofLKQdsJLU4XkxvX7qkdeYH9ECoLXOlTNpUqKcu
         qZEp8fc//TjGWsI0mKukbEvqYzT4SwPB+5/ipVfCNsfhRScYtXyDZpLbo1DdFqnjJpXj
         8Zog==
X-Forwarded-Encrypted: i=1; AL+hErECjlOzXzRazmpTmeZh5+O5XmvCdFE9VQyByqngKj3fc1gzdvAAyaIaXUTvpmqvnkGcqb1cEvtOBRs8UvbP@vger.kernel.org
X-Gm-Message-State: AB4q+uH97QOGSILX+/YYjtMcorN0VNYERs1hk1kjl6pmF/tZXXMTbmXa
	eeJxy9gVr4aZzYbSm0QjRUIxXylbjAbE++obqEVyseK87tB570NMWvQgSyDFqXAYkIihhjtMHtJ
	uufToTI5eo8onmD6PDMOAxKaDHbLz9RzRzKsN3MJN8qSkIMFH43VtiTdhhXpaz4aNcscb
X-Gm-Gg: AZFdTZerBn/R8NFS6npqhflaVSUAo3SSVuiNhKPBatCEpIAecl8NZGZqKA4tNRszDGl
	ZrnUJzoPvi7aE3IPiZ0LPX+eHbs2amunNxg59O3Nb9rFzwDZb8yab3Gjg2PLu21xz8lAT5B1a0v
	4wOgRV9TMIP22z1rjATRE5lq34am6d3oP+hEXoD90zIlk2uAllfxx+xi/AzkZkPmZVJCQSNRFci
	m+3c1BXuFI5zDZVpjo0VE3kdQSj3VECIZ3aNujWA44T4lV4h+N8q/KakMwjN/SWVpVhaoW0azOn
	D7ARavg239fWP6krD2wkUZZhHZuzYrojG8K5iIC6UgDUDKycsc6pgRw1iondfhx0ugNy85frVf5
	XiczPEhvtWGUHW6Gz0rDJS99PAL/P2cRpWkrrk51zLDxx8Mh050VWLeHUFct5WT7hPWkcses4no
	gLjsEZqe8HJq+HrzLCESKz0/3iXjFhmjOapaeOIdhAKvFzDvxBG89yUdPEwB0ZJsGk92u5+mMZ
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr204032585a.45.1797511494662;
        Thu, 17 Dec 2026 04:44:54 -0800 (PST)
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr204028485a.45.1797511494061;
        Thu, 17 Dec 2026 04:44:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56560647dsm101884e87.46.2026.12.17.04.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:44:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:44:46 +0200
Subject: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAD3ZI2sC/yXMwQqEIBRG4VeJu04YRQvmVaJFo792B8ZCmyEI3
 32slt/inIMyEiPTszko4ceZl1gh24bsPMUAwa6a1EN1UsleOHi7RM9BYPvoXVjZaddPysAYqtW
 a4Hm/jsN4O39fb9jt3FApf/20gM1zAAAA
X-Change-ID: 20261217-defconfig-etm4x-c164d7a25e55
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=989;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EnD/yq2a0TsP5MvFefDwxI3Yiw9t4yeoiIdNtw6hKnc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI9k/Fv51UJM9vhFCUKu8liC4d0oRhK/r2fj/S
 vFdjjyRw8aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPZPwAKCRCLPIo+Aiko
 1ev1B/0SHeW1W2lRWD3ogIZS2uBuzJ9ULuBq3b8Djd2IixaSgTxppB654F170rGIVOpJD2mFXzD
 zRq2rsjnD0sAoTTEJdkIGYBD4eWxMye76vc5ScXKCOgyavXmtq8rS8kbAgRer1jTmmd2TCUEakR
 VDKPm8ct87Y4LkCw1WbD+CK6Yka9vfkzj7wmZtLyU2vVdr4BJe9NB2mWTsIpCr9xA5OTQbY4T13
 viWQM/bk7SIY+zqxIVdJggwcqnQ7XHaTwzo2bTVe3oFOsnFKFVRTDlfVZXsvNt9VVpL4ZslFdJY
 CzCs3LASETdJoMhhC/kKGq3DReNHYNn6YaoZchtvdQSXlOfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX4QRF118gmjlc
 evXX4mKxLxTA+gT3xw1hEAP+QwOw0FSZu09fr9yiy78PMbOFjIsh1Bkt6Z4sfPJn8X8xberoYzw
 KN1jqH7h9SQLotxe8xAdO929xy4brWI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX6d71Wg6yM+T+
 hLP3ij7i926XB0fGCkI3pGES1uq7oM429w8j88V/Oimi/c0JopnpiAzCdjTX3y3mXLMdx1E3WkM
 IUCkn4TleIx6Uy2Pu4h4+jkEgZQcwHss7rG/ejf+m0vfoQaBJQE5IZMUIO0AGF2tGbCKqp0Hs8X
 FPG3Z11Q1ymdVyxfjgK7dt4r8ajBbq2tSlo5yzd5hGFeZlj7ibDVEJAha2OsAfPZHFXDrhiA5mu
 4Gb31vxHvpMdZ5yraaIvgFRxKoD7fDwhOiPUXzNkpH7gugBrP8AxwPrawxO+o26c66VwDQXoGGV
 dEkQXJBeVdRf++ZOdY/LTnKIHDTF04pSPkGi+B6/4dDLoCi5OvPYRVWuUH2xlJ1vuvkBDH5oDWf
 CUs8ax2d0r41950oR9GZ2tQKAs5gEhFK8nsxyECgwhfeTIKwO8Vv3Yy71VlS+dYu55Kngkc328B
 j4kPxXK3+8xQbQVmxeg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23d947 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=dWwH4XSSQewwzTm7diMA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 1TXRv8KEgRkopf4_2oojDRYE82vBH8w6
X-Proofpoint-ORIG-GUID: 1TXRv8KEgRkopf4_2oojDRYE82vBH8w6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170050

The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
device trees, but defconfig doesn't build its driver, while it builds
the rest of CoreSight.

Enable it as a module, like the other CoreSight drivers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..ddd054bae0da 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
 CONFIG_CORESIGHT_CATU=m
 CONFIG_CORESIGHT_SINK_TPIU=m
 CONFIG_CORESIGHT_SINK_ETBV10=m
+CONFIG_CORESIGHT_SOURCE_ETM4X=m
 CONFIG_CORESIGHT_STM=m
 CONFIG_CORESIGHT_CPU_DEBUG=m
 CONFIG_CORESIGHT_CTI=m

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-defconfig-etm4x-c164d7a25e55

Best regards,
--  
With best wishes
Dmitry

