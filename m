Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971948;
	b=SdlO91RqxBNrHsXWv4Puw8Tlq0rOorR0rD57BlQ68BImyF+TnRjrs8r28z/wsDouSCzb
	 3NoFtDvltNC0PWu2AKHcfRZ9IU+8nEHfVLiqkTgOAQNDugUZq+5RSmiYuJCioTCwidBlU
	 K7wD8OX/73FY0oQyHjy/kFBitEZmyll5kFLfKhXw8SJ+azhkdGYttx1Fp2wbQCxHj+pMl
	 ZhoiGV7iCGI5dDqpC1dq8gsu2manVb/bYRpMDb4rsxFC6ShhWKLX2AFtX1EIT2/TPxohF
	 mhc/yUYa35000FP67tJDt/2WGl9WmmusxARv9U2pes4fK/yXJIi7RNPp+WvVE+QF0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWwCaXpFEXw=;
	b=EVGK8xh5tR0X7ttQ0xhYlp2iQCJIqArFb8+xeLTUcrgRHjS4bZ8eDBl5GS7GMrW/nNWU
	 D0z/CHZTalZ2hNp4x+Xxj/6wMGVY4TwDEnM3q7K7tGZVn/8IvpaMps1WxduK3xSp2NWIC
	 Cye2tjdMWGeYhjE8Ik8tu+8tsF9CC4HAe04tYZYHAKWrhcjxUIDOCz6a+c1g3XmDTW0xp
	 s+qnLPIlYqeHWvG5uKvyi11LzTj3MvV5wvpA/iyWL4pPfqRP0VdNeqPWg6ci50lhjaQ2Y
	 iWl2p4K8PsdwutnWG4FSFsGdM3syLpgonagYdkSt4P8dufNy/dMduCY+8H8vKZBOssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvfvPv7r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FqonPoV2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0684C606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0684C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvfvPv7r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FqonPoV2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uLEZ1848068
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWw
	CaXpFEXw=; b=WvfvPv7rWXIIYDVZ13gERi7JwzUpzEWerQYthDfeuO1MFG2M0EA
	m4jcztFU/6nWxDJ4ovG24UaCWRlVZcvfTo5olRfsHRgi2TylEX03rvOOgm/6p9Cb
	vvHeKr/ijONixjNcQRvyMUiPL7kv4b9ipZw38vN/jf2Ud0ZuRndI+7ypJXm90GY9
	3KhCl1HkiQrTlNBiaOEu083tjV1qNDOGHFbsHmBevYfOrizfXoeSHUl04IGeUfl4
	15S2ClizIQJuuH2SPA9NEBt6I60oRVegbgubkBfMuIoWEffb9xyVYn86+7WWp6SP
	Pc8Cvs856EQcMLq+/RQpCDtvJvgRO9xsqBg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb96wf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:52:27 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso860501b3a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796971946; x=1797576746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWwCaXpFEXw=;
        b=FqonPoV2qE/3GQcgm3k+itekvqNVTRwD/+xqFHbnqh1mqFNpzI65Adp6gC6sqEj6LD
         /07YAodkxv6BPQFZ/0zQLXw+R4qazDNkokg6HryFyf5fLLON3iiEtvoYqWLjZBKzQCYJ
         C+epgq/96+2Kz/roD1bOwYnAdgYVXgaEGE9PNRV5SDewjnOYR3g3tThC0tvhaQtjynVK
         ZZGfJpXwOqgb4JcWLIiYBQITF1uyK9Otb9Rh0mP8X6USD1DiWKOV8EhRgDBlIgg1lWJR
         s6V6hjFJwmtCbQNzFLhfA99z2HjCu+P5bjUyI/Xdyql527+YIxsF7RxkGoXbgGFUlBTu
         qpow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971946; x=1797576746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWwCaXpFEXw=;
        b=UttuLFhQWBnXaiAh3RKxA3PVPooGolRQMGdy18lIAqvdXHJludnNR0jonbArbAAxxf
         AyTBfC57JkrkqmHJd6pttow7/Ec0Oyn3t9E5pDUMlVWkZD3jdiyjIdN9H4wE3PZ+fRlY
         HUmqtPryPvBQHkQpW8Xq8wKUGFMviJxfC4/Tm8uS8DU1xWW6hskNVU1DV/KvnQLrZvc6
         AUTGMdIvkE4RMcUMvGz2O/tsY7S3c3jBqdGZiv6d39RupIN5j4C5PFxNORa1opqmBkcE
         eKFTlSwgARnAanF0tQsxWcKvxeQDdV9oKIDDE7Ju5Ytm06AJVha9vRVMSt23djeqLqPb
         VH3w==
X-Forwarded-Encrypted: i=1; AL+hErEsFukGRUUIY3+9mt15wrqYy3W8GPWyTgl9wtlSZQIz4hpvmKZfttJ1hymXX0ioPT5ZiyWt/OetWGY8WB7y@vger.kernel.org
X-Gm-Message-State: AB4q+uHLSx5DrQhUSt06e+3WGTCWGN2d0PulnobLZY2jcLHOvNA0gSXy
	MtA7P1K1t2mh3PnG5qIUyf542hsHt+gqx+mABWmu2qnk+dHhhlWVFy0F/dJTDtLx1bTPprStBBt
	/heAHX15A0Dh0yFT7xEKAtmAWCgJ2elkvKIp9Mn1Z1lhmacIWO/NSEGXjIsluEiXYz78t
X-Gm-Gg: AZFdTZdyA+ZHVfCTN4PJE4hQbKmgCVczRN0rN4iWyIOVZvZcHKEkk/Qz6e1HABDJhyJ
	EYoiUPxnNg2hMRMP0xts92u5FDGqhFTjDgn51lxwIpaCbj5FhwL+W+tL/EQ7egpQcczftm0KtVn
	lklt8AHyQWUJUUfBDt57XlTvcOquadO297aVR0B3dAZdJpu+3tUGHvKL3LLzkjzXM+JQ9CPn/0c
	6yU+AlUZu8/ex3nvCqmfZVykp9HxHAa6P/x13qHW8zWrA/wpH88jffW17W1p9zFmcvYHAjCFsdX
	iF+R1kDs73NvRG+88QsTUKK0TP9MQkNJgZk0e+xcS2swnqInZHyJZP4YAeh0wcNwtqmglgtLL5t
	deHMH8K1IIFmsE82gXlEV3N8Iec7gaBwm8+XCiySe+A8NjrOH/p+ELt4WpO4jm/HWfvQBooD2jx
	LZVFE=
X-Received: by 2002:a17:90b:4d05:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b8ba01e222mr1394648a91.0.1796971946394;
        Thu, 10 Dec 2026 22:52:26 -0800 (PST)
X-Received: by 2002:a17:90b:4d05:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b8ba01e222mr1394626a91.0.1796971945890;
        Thu, 10 Dec 2026 22:52:25 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1260530a91.3.2026.12.10.22.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:52:25 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>
Subject: [PATCH] phy: qcom: eusb2-repeater: reset the repeater and program host CM.Lx at init
Date: Fri, 11 Dec 2026 12:22:20 +0530
Message-ID: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX4dESn/qIm+RH
 RQNxD94FQnhAFd1J2xy0H+Fip36Ymed8HQkrHWZVjvTv31V0amV0TPagvYyIUiNTbCvQbxLORPV
 GDd1dZptc6dN+dbrKNYe30LL5tq+eAM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX4ihWUqZPf0HN
 mcU1Q749Q98Bf3jnY77GUB4lt3+mc0O05bhCNDpNZ1uFM1KNXlklCsbh3D/l5ytriJzRyBRYkkq
 zC4VGxZfbxloP+qJFWRiweb/mkn0oWdTQJaatx2FZHT0heoC1SSMAbl1DMoNT0x41NTUkqWsVdV
 EUCT8MGGdyjFG8i27YwwIHto716Etv5MynGgYaXg69P47uYHQoPijEJdP3l7Z8lzKDRHfapjOFG
 zhS4EFoRvaGuaIo29CAlfcxLoPQK0l7EU+jIIgkZ1VWs6ZXFQqgR12rnI5fzJ6/gF195oSym1KY
 /VgOLvQdKylpurpzuLisjVwG9M5MOzVQ7INp+6DbLe+hOHWJPwmPzVegzdzjZ5UvIKTUdeOZH5Z
 fLHCuHA/5Wh+nC0idqLo0AgsfDa3hdgd3dAorVFkwvZvF4JvhR9pDcEweFnGl8X1ncKfcXFqMi1
 dkcvzRtEdRU8MxPP03A==
X-Proofpoint-ORIG-GUID: m9WRIwNgu6rPywHaOWvCPGIuTz7pwzTV
X-Proofpoint-GUID: m9WRIwNgu6rPywHaOWvCPGIuTz7pwzTV
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1b9dab cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=KzvK5zxCEOStuqtJZ78A:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110027

The repeater init assumes the hardware powers up in a clean state and
that the host-mode CM.Lx programming can wait until the first
set_mode() call. Neither holds for a device that is already attached
when the system boots.

The bootloader leaves the repeater enabled, and its supplies are shared
and always on, so the repeater survives a warm reboot still holding the
link state it had before. Unlike the PTN3222, this repeater has no reset
line the driver can pulse, so a device attached across the reboot keeps
the repeater wedged in its previous state and never re-enumerates. Force
a clean state by toggling EUSB2_EN_CTL1 off and back on at the start of
init, before the PHY re-initialises the eUSB2 link.

The host-mode CM.Lx programming is only done from
set_mode(PHY_MODE_USB_HOST), which the USB stack invokes after xHCI has
already powered the port. For a device attached at boot that is too
late: the repeater has entered an Lx state and CM.Lx is then prohibited
per the eUSB2 spec, so the programming never takes effect. Perform it
during init as well, so it is in place before the PHY and controller
come up; set_mode(PHY_MODE_USB_DEVICE) still clears it for peripheral
operation.

While here, widen the RPTR_OK poll timeout from 5us to 1000us. The
5us timeout was smaller than the 10us poll interval, so the status
register was effectively read only once; a device that is slightly slow
to report ready could spuriously trip the "initialization timed-out"
path.

Fixes: 56d77c9a10d9 ("phy: qcom: Add QCOM SNPS eUSB2 repeater driver")
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
index 89bc1c89fc85..79497f86993f 100644
--- a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
+++ b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2023, Linaro Limited
  */
 
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
@@ -153,8 +154,26 @@ static int eusb2_repeater_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	/*
+	 * The bootloader leaves the repeater enabled, and its supplies are
+	 * shared and always on, so a device attached across reboot keeps the
+	 * repeater in its previous link state. Toggle EN_CTL1 to reset it
+	 * before the PHY re-initialises the eUSB2 link.
+	 */
+	regmap_write(regmap, EUSB2_EN_CTL1, 0);
+	usleep_range(100, 200);
 	regmap_write(regmap, EUSB2_EN_CTL1, EUSB2_RPTR_EN);
 
+	/*
+	 * CM.Lx is prohibited once the repeater has entered an Lx state, so the
+	 * host-mode CM.Lx programming must be applied before the PHY and
+	 * controller come up. set_mode() runs only after xHCI has powered the
+	 * port, which is too late for a device attached at boot;
+	 * set_mode(DEVICE) clears it again.
+	 */
+	regmap_write(regmap, EUSB2_FORCE_VAL_5, V_CLK_19P2M_EN);
+	regmap_write(regmap, EUSB2_FORCE_EN_5, F_CLK_19P2M_EN);
+
 	/* Write registers from init table */
 	for (int i = 0; i < rptr->cfg->init_tbl_num; i++)
 		regmap_write(regmap, rptr->cfg->init_tbl[i].reg,
@@ -184,7 +203,7 @@ static int eusb2_repeater_init(struct phy *phy)
 
 	/* Wait for status OK */
 	ret = regmap_read_poll_timeout(regmap, EUSB2_RPTR_STATUS, poll_val,
-				       poll_val & RPTR_OK, 10, 5);
+				       poll_val & RPTR_OK, 10, 1000);
 	if (ret)
 		dev_err(rptr->dev, "initialization timed-out\n");
 
-- 
2.43.0
