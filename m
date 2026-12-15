Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360325;
	b=pc7YXZgI+UlsuhWsSsscueHSZpgZfx8Phz/bXe2D6u1+66UtODyRHUqF5MDVkpPi1hWR
	 TfVSptossUzHCQGBA4txASUJvoMOGoFEh6AXi8BU2t1s8ibgX/UYZBbgtzBnlMsf9V7IH
	 nNSfGJBxxtx7vZlLxqm7y8MJ8EXhyvfLXIvvAYp6/XP54pnExYlJkrBNUWPlG3lxPZPbF
	 F2SzcbVct8J+V6NDSlbpcluecMcJsOI9hvzbQJ9nr6/r0h0biN9SYiOX0YU2VTrrbS5yK
	 37WWBSmTptGr702gKOoAw2U/RtU0f7Rn4WjJz9pp09ROJXi+C10FUHwA1rJLov7xNrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ob+Z0Kif0pUlCB5DZeLLISJ3q0g0zUGCVUlzW94zgo0=;
	b=QR56Jv2ZToel3XOqqugxL15QT3PiEIGiUGZX/TiHs58yHHQzALFxltvTbuZV8hf62Lt1
	 05SCbXD2CcGDyA3IveWmM7O85HFvh+1aDsDRB3Rze02I9XhT4UPuVZ0l5JGhFbNCVpVXS
	 V/gSQqSnlfMXObb7X5c9Bpd2Uoe9t1xEdH1M6Dc6ApXBukcDeD7BVBpPXZuVXgNclM9nB
	 v+Tp03Y15UNtggwt4RZq+Bl8xCwHgMtxJHVCS76TuQtxvoPzV9NHNxJpAmBAoZSfEjgqp
	 hpbgLTYzt3JS3JC+cScCFJjoBQbSPSgMexFY+ZIYAyWch0s7ro/wifmsHV0JvwDKz4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PdEcFYb9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OMJEuqvU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF25606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PdEcFYb9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OMJEuqvU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwfLV2589881
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ob+Z0Kif0pUlCB5DZeLLISJ3q0g0zUGCVUlzW94zgo0=; b=PdEcFYb9KXjPUy7u
	zFI6Rc+lrjGChtlGqWhKWinSqW+qNiR6UBQmac5V79oU+t/faU42LhGIy2ZzfEkf
	OBhHv5lMtlwm0Z7EgL89dGWzG5peadORM32iJMKp4YlB2Z1SV0oLdLBRQvOGcN8m
	vRaD7KLFWXtwcsR8gejQxbwt1kw+ndtyc8vYtIzH1YlVrIqcM7DglWOMPKU3KU8u
	IshlwoLaatUdAmKzhx4pSl15vcGws8+TLUdyq4Cf1Y73Ru6B8V4SVY0r9KA8RN8h
	lMVxv88lMlhQnQId/+WmiyWAXT5Q+OQZKGoDsTk81UcRQMHjSFIYSXKIaCzN40CQ
	7MIjkg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy95wc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:24 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db2b6d1803so734544137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360323; x=1797965123; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ob+Z0Kif0pUlCB5DZeLLISJ3q0g0zUGCVUlzW94zgo0=;
        b=OMJEuqvUIKqT21Fzcoz7Wq04LXN23ld794X0BCOUUWUktevrsnyI2REZmHPVVVkLdw
         FlAmanGYVCz3MHxLHyJ4xZeR26zhcOztkXRq2csx7ezk5Y3jhj5pgw58Ki8hyKDu3k/r
         C0BvVDYuWaLuVCOw/VGHkyEY23samscEfDfWpcTSKIb817smh+oJirICAr9j+fYsHN0x
         GKaGrnaHVR+z3sCsdlbfR6eLyfaZ45QXPO0Zlxz/EJsMgqPNXX0nR0dQjUuL+GaM5MAR
         QHWDAIMET6zY9A+qrDYctPz66S3Njyjq1un50hA+QC13SQwI6n07Espsm+sBV65vg5xO
         z1WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360323; x=1797965123;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ob+Z0Kif0pUlCB5DZeLLISJ3q0g0zUGCVUlzW94zgo0=;
        b=bQLr8iHxRwvNfV/LfbmM/4ePiMleQ/a4MdmWhwj59Aus18+jF2Bts45owSfo6w9+k3
         JhJryl/pFQeC8UhjdRFcz+d8hh4fTA5Jw4qxk40Ev1N7h84yL7WksoxLfSLQeglr5k13
         IZPnfYv4lqMm/LCcg2L+H7nXTYo0WbDgoOjMAeTHP+zEJXfTnIFJyoclUH28GTxbavDT
         HAsNPHOadcjelm5HPz2KAJeQ5JzfhQoMq/VCaxnv41hpEDgJumNhUY6mD47XhsPdL3Fw
         RIwetBYv8g6CMeOlH6McTGWQgFuBjHK+EfRXSar6UhQOa4JBz29sRpGmU1936Cha6IpG
         gYHg==
X-Forwarded-Encrypted: i=1; AL+hErGGkgSFTHuAj0B9woXrtEXHMuSF73+76RormTb9nJY6/FJX+4P7qNVhnkaGsEKKOpyr2tL4gUwO+SnpoZtu@vger.kernel.org
X-Gm-Message-State: AB4q+uHKYYkoctmBiUpVo2zNc8bt/DlapTBH7trz7BA3SzrlU+fsEimL
	lIounYumToextOKWbIaMXlkd9lGDGVyhlmUm5SIqB9KReB3oaY7V0v6oQy/dzQawaXj4SDODSBb
	39Ig9ZO24UszMZYRUuvNqh1KCYgDD0RCSPoM7ID/EYvYni4iLh6ItdKp4xb0YrEuJJ7Wk
X-Gm-Gg: AZFdTZcdWB0LUM0WU/CLDVWKw5ZiljmGdy/pOD2JrhT7EPrGUhfN80SVDrwdB/65scY
	QSkPJdTTHoSCg3+m19X4vkP8kP8z27RF7guDhBeTmk8UnRjgpL3oB57JgQTB6NbLYwbzeHrjqWU
	MWWozR7suawZAys6DKi/pqi8JD5+ErEVMzNLyFOm4+oStDZeX87Q3pGB4ge+N+yAUYczNj21u4J
	gXj9JL+Gk59QBSW4NGBEy6mPDZ5zc0jNhqO0lSBbENBmpy8nIh2l875hz+ilBvBc1jsWI3hjakM
	gTMMWGlB0iaQKGk6IiVJfnB9KPvWExzIT1sS8KJBTf4itBfbgaKDjq6cwo1fg+xA67jZUFx8jdx
	N+goOdLPWnF4RHD1uev2FI4PKYHc4Eg074EPSD5jCSbG7wZ7trsvf4unQvO+o37QMzqrgtT1T9h
	jR/OF1+du6juYuL+v99Xk0dlSt9V+vKa/ztRvJ6lA3r2/MtFp0lyHcDPbyW2hAa+wiuqYFnofo
X-Received: by 2002:a05:6102:5123:b0:7a1:f7d2:e82a with SMTP id ada2fe7eead31-7dbd045be87mr265820137.35.1797360323504;
        Tue, 15 Dec 2026 10:45:23 -0800 (PST)
X-Received: by 2002:a05:6102:5123:b0:7a1:f7d2:e82a with SMTP id ada2fe7eead31-7dbd045be87mr265807137.35.1797360323023;
        Tue, 15 Dec 2026 10:45:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:45:07 +0200
Subject: [PATCH v2 4/4] usb: chipidea: host: calibrate the PHY after
 starting the host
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
Message-Id: <20261215-msm8974-hsic-chipidea-v2-4-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1651;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/ks9vNrBBOruiVOZVYgte2Zj+i1Zfj2RHWAODQ+933M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYq2uPjRB9cFcmZG6UtlgED9eJxEntHWflGm8
 qTvFy61DsqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKtgAKCRCLPIo+Aiko
 1bPXB/9x+H/A9+6werPUJl8JUskLxluCUbjJfbUY7u6+9EoX9xaBJLs1KcDxahm0pkQHO5LGTIq
 VQ8lk2FGhfLXEgFfATL4tJeccDjo1E6QElq/5gamXQaPVXRiPj+1+272l4ZwGZyhpMLqXkCVNR4
 cZYuwIoVZvRWxZRutekaOg3uZjf4fz6pmyeC75XO71Q20eQwy1w9yffohUnvvYA3fQxAQRRop/R
 N9pd9VhNe5tNQvlCb1R5Yf5donP1CtzqvZ1hqW8B7BrelpOB5J6F1IWSXOXvP7AMRG4hckCCYus
 NjLOz7tAbsf99tK0PNbWNsSHh9FCVpSRYp6csS46/ojdwnJM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b218ac4 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=eoJ_6RDj2L3Ezgz4JzAA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: bjckeT_nlwtjVvE5MQBujUix9BC4WUtj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXy1Z9zIcX3cRa
 4M9rZo1WAHYvocd3wmcQFbqZXjS7E0TBwpl70QtsDTz+6giR9rFjZtpt3Z4VsMCsu7S5jzi9uGF
 1hhhkzeK2B7TeKhKY3+Lat1dlGsMpUtnrMGDpuh9yWAJTZ/kQWIWy9GZVVMsXs9WeBJZwOwT4lZ
 aht3lRdhauwk9OU1Het6A6zOeIEGXYsufVpqDclw0dPbZ2nemJHLSiSoSoUFZqx2+ngUoulBg5C
 oSZQBf9RnDJAeNCy8gWXAqRdhrzJNPaW17wWz0W3CA58E4awgEoxAoCm+xrV5LK5OAl3m5UWyJt
 zPKfZdeVTnO+s/ENrgnIKOIQo9QesGcIL0ZiBE+rIHanDxzRCBVCmZAgY2BEKtepVyceRTwsWAP
 PHO/I174COFRYwGBSPXQiqVurgnBWFsb6Ml37BP+MfYQAKJEryEhc8EUDouhWX1wyxPzc9WjA/p
 v9hrngiTGyd1yqwQXBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX9P0R7KaybOd2
 UfOLb+xhkbsE0mO0D9/VhSlgTAL6TOmVxgXm1ihJhtLb8JXwHY7JMg64iE4djMEVD28PrWOnuxd
 o64VKfPkTONuuD/2Uti+s6Z2TX05xpU=
X-Proofpoint-GUID: bjckeT_nlwtjVvE5MQBujUix9BC4WUtj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

Some PHYs need a final programming step after the host controller is
up: the Qualcomm HSIC PHY latches the device connect at the moment
HSIC mode is engaged, so that write must happen with the root port
already running, or an already-connected HSIC device (the strobe/data
lines have no hotplug) is never seen. The generic PHY framework
provides phy_calibrate() for exactly this kind of post-init fixup and
dwc3 already calls it; the chipidea host does not, leaving no place
for such PHY work.

Call phy_calibrate() once the HCD has been added, next to the existing
i.MX HSIC active-event hook which serves the same purpose. PHYs
without a calibrate op are unaffected.

Acked-by: Peter Chen <peter.chen@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/chipidea/host.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
index 3862aebccb23..6b75f90709eb 100644
--- a/drivers/usb/chipidea/host.c
+++ b/drivers/usb/chipidea/host.c
@@ -15,6 +15,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/string_choices.h>
 #include <linux/pinctrl/consumer.h>
+#include <linux/phy/phy.h>
 
 #include "../host/ehci.h"
 
@@ -192,6 +193,8 @@ static int host_start(struct ci_hdrc *ci)
 			(ci->platdata->flags & CI_HDRC_IMX_IS_HSIC))
 			ci->platdata->notify_event
 				(ci, CI_HDRC_IMX_HSIC_ACTIVE_EVENT);
+
+		phy_calibrate(ci->phy);
 	}
 
 	return ret;

-- 
2.47.3

