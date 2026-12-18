Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593742;
	b=PYON1uHjP0ZEqYWWsfDZbInKwDCpEgnVPtddiqsl416iN/v9tMCtcoBwk5+KqOfM8BLb
	 ZVmkNBO3StYsTY3f1fW0h3oIJk0JP7jbiAYzUrHaf/0w6yhpzdHZAnJvZrlB8HYvtklHu
	 Yk2FBiXNs63o4hcH5FMVnKXYvZT+uKnb+xfaDaewrq4AwfZoVQLxqdJzdsyVVGK+UxLr4
	 b0WGbIOYKKHIzEy3QDEGZNuhKVqk2xGlb7V1hBMVy+hk6ErAO6J58/kyiNDh1CncR2SIs
	 jDS7bBWPKXt914Pgr7fbkg2QVkNEIxhQYNHHEHZ5weLFVJD1Jw3b1ZYP9pMbOXdg2Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wyqtdPdlkaZ7G2VJn/lOl6OrsYezHZilx+jqG1dieqI=;
	b=GEa+WXpW5B+gbmVpPk9WBbELMNDTIXVfc3rJsDCD76wOK3gZ9dvNrk+MiqbV39NoSAIc
	 xLiaHsbxyZkjeLVBeP0he9GvjsIh/E+YXIYHLZq7lgdiij+wfT7vPhcoa6jMWDMF5pazI
	 y8Stmv0JAjK4wMWQDFYy82FEGXqJbdWNQMpT4UdUf39LmA8cxL91qn4JvTWObKNmxhkF8
	 Wdbg6foF81qOqx9ReXKBReSFFlBPpYB9Z2tvtUqaOoxUpKrVwMDPQ1s6Q+4EjMCwjWC84
	 9KD2nxCWqKRnrjR0e2UFdJfuyH2gs17nuLxfBRgLPAMUFp2hmLC4PVrDRuX/CaTk98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TESiaZyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgR390y+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DD4606A68F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DD4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TESiaZyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgR390y+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwUs2852140
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:35:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wyqtdPdlkaZ7G2VJn/lOl6OrsYezHZilx+jqG1dieqI=; b=TESiaZySlyNVYVe9
	FvIMuVmIb5Z4NzYoL/zz3WocSelRB8CiedWdvmjSKt2olGuHVP74hV66bdO+EOe4
	IwVzljxijhOA1z2m3K8Z1OMUE1CrJYidm9sNJM43p97rWoQ7nJXG7OQ3YLvq8G05
	JmPVrsgOPHIexKN3GVJEsngQBIRx5PntnWD0XMaJS7286zRybChi3ubxgT3DMWGZ
	fEszRzF0cmle1h0gfpI/YB2JQrBRbKXXK5nLT3EZZJpDmp1F9MzBHqiKvy3T1oC9
	eccTI1kWvkz8sU0DWQ7POnFHEUt/BmFGwzhFo53Ay27MND2YGm8ovmgB2Uzg/DjW
	K5CRkQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb97f7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:35:40 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso4516083eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593739; x=1798198539; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wyqtdPdlkaZ7G2VJn/lOl6OrsYezHZilx+jqG1dieqI=;
        b=UgR390y+Cc16+HZlvuCCzmyPHNKw0T/hG3DF0nMz1z9/tB/LHNQLd0nkdlsY1V35yX
         Yhf9Vt3X3ddv+JemoAPlBPs0n6q4BIALysCnIlnQIUap8YugGp4xuqeQAo0VbUurEYM8
         Kz6YEyo/p9RMCg2Xb5/Qv2MB6Q7sjrxlyag3X9r3kskt+iorx4dJKexzMwmW/uoaoH5q
         /Fk0PrQ/mwx4qltmOYfsJ4RWEZ64hhm8EafTh9y2P8MsVwyS6aGNWY1buko1ITM7AMzk
         ffAljZicCswq6kk8dRGQIbeLsWFzr6WOPsHTeVgxGrFPgll1fjmiF8NOrBu9ljFR0otM
         ImCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593739; x=1798198539;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyqtdPdlkaZ7G2VJn/lOl6OrsYezHZilx+jqG1dieqI=;
        b=Kq4bFmY1kGpA3udO7532jzwdb6MvXYRoD5yBgfC1SLDzSWBbEB9REj5Sg3ypjPCp5i
         oEcgdtkZtccGlma+ZrB76TTjOTRByuFL/Hh9nEzF4xxXE9X8wCRW6BXXGxVhziN/asIl
         Qwp4wWZAvi+E93af4J7LMN4UeXwEkHH12u9q47O01496OmjbAt+EFYlroW+V+Agg08Mu
         mpD47T+oFM9gJhq5EoJxBD2TIZs7sOzIGVNY1i/Pe7d38798NeCJSwrulFNkpeJWQeKB
         2ykePNCwFlBVSD8hNBIprRKmuS/N8hsHobDq3dujCGoptTpEium/CqbeljXYy8YyuOTq
         B+sg==
X-Gm-Message-State: AB4q+uHd8EczMVEAZazd1nbvZgyTqSjIaClHPgSI+lTcej6oXZJjCPm4
	i0OL+so/pu2sDQ8xOd4nnaO3md6bKun+bnpeExL+X5WLK5gYizY5lHTUVtob2asAXiXIKrlPr2z
	MYYvgkaoPL/muBDODEoLKYtbEzuSBlawFIEHWW+rtBVy5Yv2lndLL6/xolnz/tZPEhe3fo4INBc
	AW50S0Qg==
X-Gm-Gg: AZFdTZd4NF1JekcVBvaeywRsgyPJsN4+bTEpd7pLIelNak+fWLwzijbKqL6kivTDFPD
	QTlXJHb36usZ0t4amZGkFS3TMJMHNy20HgTDB2xAhEAucMlmwRq26ZK8jHU9t5RTx0JZ/0oMWDK
	dAa/uHWNN84EGVDMZxuSkIIwf3gP7C+ySWzK6AEyedB7zPQMyHgqQoyMoEGo8KJ4jdeqk9clUG+
	ccfDrIY8bB3JFDaBNiUNkgl+suZE6vDFsfLOxjDLa437j2QEeLhwDwZ81tTLqEaEF0UGEp6dyg5
	Y70lp0OrzmDafu56SSZrug5BgBm9YRZNMSYgRqwadpLe/GD4wSI7u8vNusvvTT/xf+mBzI6rj8T
	bq2En9XhoYkLP1ha1MtAnVaiRZC2tMNEPj9zYNMGYs2s9yqD1MXj2HYok/rUvVDix1hhuAq0nQs
	Yma7jUyd5nVuwn+FU3IDm/L1Aoff1GxKfRvu0=
X-Received: by 2002:a05:7300:545:b0:387:6059:8c31 with SMTP id 5a478bee46e88-38a725f65f8mr6463970eec.21.1797593739112;
        Fri, 18 Dec 2026 03:35:39 -0800 (PST)
X-Received: by 2002:a05:7300:545:b0:387:6059:8c31 with SMTP id 5a478bee46e88-38a725f65f8mr6463933eec.21.1797593738549;
        Fri, 18 Dec 2026 03:35:38 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a7cb3c919sm8231556eec.6.2026.12.18.03.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:35:38 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 03:35:31 -0800
Subject: [PATCH v6 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer once
 the service is up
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
Message-Id: <20261218-gio-framework-rtc-driver-2026-10-12-v6-4-b1cb790c2d66@oss.qualcomm.com>
References: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
In-Reply-To: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797593732; l=5967;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=h8tYVA6RPJW0A6v+BpvB32o4K0q/hKPp6QVpvSDeqYU=;
 b=ulM4I9Iq9do741IFIn55oAGBXOcOaFeT/oozFRy5DU/7KmvwShD7mUzyuyX98V1Q+LzKq9ANo
 83bSbOUDBtVApps8/m8/hdeeNp91WDjSWq4HlPYbX2rQNeD7irK7Udb
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-GUID: kYyWhqvOA9lIytOIbb9UKasCx5GXUEwH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX3rAoGMANBJYQ
 YTCbvfpLOegP8lhEbySsNM2EhoumiwgKqddydjEpyrT/iDRkYYOAKqs4Bds6B6JBPpIKMJ/zenP
 8DWOl4W8yULuK4qKTVrIa62ckEbU31k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+mReaQijRas6
 JOtl3xId7XWCIOIX3o5e6Po+YXh/kxI9FrjRYUTNwDAiyROOIHHydQ/RVL6uG663IyHb1NpJJYn
 15/1ItEurum6sjZWHC1sXYqJIRrT264dhj8iyHKRJp/0p6ZezM3M5o7gvPph9L10Jyp9oYPyXLD
 PCx7LqpVYabP4yEDyASmgmd86MMw5NbLBQDpIqi5Q8i7Yqqp1gnvrtBrp4dnnLE06BP1IG3RYEo
 mMEiVD7LUvXt7pqEFvKiyZCmRq5UMdEJdGYGCJ4XSC6bPbyxZiu8mP6WDOq5N7wT6RKWzHnSXe+
 mPtYm7kFCBoCMfAOuKCmSNcfNVPEHgeHU3S3zEiJ2g/lt5G0PRo94LyWryu/C84021Z+knIxBR8
 EE+X5tmrTcHrWi38AkAbSOaMFB7VucdR8P+p9qfIuJJfPFlTrBkYxTHD0mFeelnwBsLEKuWDJ5Z
 yqiRf91MoyrYzFDJGfA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251a8c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=sslTmYhAndsoWj1fHIYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: kYyWhqvOA9lIytOIbb9UKasCx5GXUEwH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

The GIO RTC is exposed as the "pmic_gio.rtc" auxiliary consumer device
of the GIO framework device. Create it from the init work after the
PDR service comes up, so the transport is ready before the consumer
driver probes and accesses the GIO regmap.

Since the consumer creation may sleep and runs outside pgio->lock,
serialize it against pmic_glink_gio_remove() with a mutex that remove()
holds while setting @removing, and re-check @removing under it.
Otherwise the init work could pass its first check, let remove() bring
the GIO state down, and then still create and probe the consumer while
the parent is being removed and the transport is already down.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_gio.c | 76 +++++++++++++++++++++++++++++++++------
 1 file changed, 66 insertions(+), 10 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
index 7cbdc1f5c8c4..312f2242538a 100644
--- a/drivers/soc/qcom/pmic_glink_gio.c
+++ b/drivers/soc/qcom/pmic_glink_gio.c
@@ -11,6 +11,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/pdr.h>
@@ -103,6 +104,7 @@ struct pmic_glink_gio {
 	struct completion ack;
 	atomic_t alert_pending;
 
+	struct mutex consumer_lock;	/* serializes consumer creation against removal */
 	spinlock_t lock;	/* protects the transaction state and flags */
 	bool pending;
 	u16 pending_opcode;
@@ -113,6 +115,8 @@ struct pmic_glink_gio {
 	bool service_up;
 
 	struct gio_write_req write_req;
+
+	struct auxiliary_device *rtc_aux;
 };
 
 /* Must be called with pgio->lock held. */
@@ -329,12 +333,61 @@ static void pmic_glink_gio_init_work(struct work_struct *work)
 {
 	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
 
-	guard(spinlock_irqsave)(&pgio->lock);
+	scoped_guard(spinlock_irqsave, &pgio->lock) {
+		if (pgio->removing || !pgio->service_up)
+			return;
+
+		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	}
+
+	/*
+	 * Create GIO consumers after PDR to ensure the transport
+	 * is up before consumers use the GIO regmap device. Hold
+	 * consumer_lock and re-check @removing, which remove() sets
+	 * under the same lock, so no consumer is created once the
+	 * transport has been torn down.
+	 *
+	 * Known limitations:
+	 *
+	 * - remove() takes consumer_lock before it sets @removing and aborts
+	 *   the pending transaction, so it waits for a consumer probe already
+	 *   in progress, and that probe cannot be aborted in the meantime. If
+	 *   the transport is removed without a PDR down notification while
+	 *   the probe has a GIO access outstanding, the firmware never
+	 *   answers and the access only fails after PMIC_GLINK_SEND_TIMEOUT,
+	 *   which delays remove() by the same amount (more if the probe makes
+	 *   several accesses). Nothing else is affected, the removal just
+	 *   stalls.
+	 *
+	 *   This could be avoided by setting @removing and aborting the
+	 *   transaction under pgio->lock before taking consumer_lock. That
+	 *   would, however, allow a consumer probe that already passed the
+	 *   @removing check to run while remove() marks the transport DOWN,
+	 *   so the consumer could be created with the transport down. The
+	 *   stall is accepted instead, as it needs remove() to race with the
+	 *   consumer creation, which is rare, and it is harmless, whereas
+	 *   creating a consumer after teardown has started is not.
+	 *
+	 * - A PDR down is not serialized against the consumer creation, as
+	 *   pdr_notify() runs in atomic context and cannot wait for a probe.
+	 *   This only matters when the service goes UP, which queues this
+	 *   work, and goes DOWN again before the consumer probe is done, for
+	 *   example when the remote processor crashes right after it came up.
+	 *   The consumer is then probed with the transport down and its
+	 *   initial GIO accesses fail with -ENETRESET (the pending one) or
+	 *   -ENOTCONN. The consumer is kept, as @rtc_aux is already set, and
+	 *   works once the service is back up. The race is considered rare
+	 *   enough to accept. Consumers must handle the transport going down
+	 *   at any time anyway, through the GIO state notifier.
+	 */
+	guard(mutex)(&pgio->consumer_lock);
 
-	if (pgio->removing || !pgio->service_up)
+	if (pgio->removing || pgio->rtc_aux)
 		return;
 
-	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	pgio->rtc_aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
+	if (!pgio->rtc_aux)
+		dev_err(pgio->dev, "failed to add RTC consumer\n");
 }
 
 static void pmic_glink_gio_alert_work(struct work_struct *work)
@@ -470,6 +523,7 @@ static int pmic_glink_gio_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	pgio->dev = dev;
+	mutex_init(&pgio->consumer_lock);
 	spin_lock_init(&pgio->lock);
 	init_completion(&pgio->ack);
 	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
@@ -499,14 +553,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
 {
 	struct pmic_glink_gio *pgio = dev_get_drvdata(&adev->dev);
 
-	scoped_guard(spinlock_irqsave, &pgio->lock) {
-		pgio->removing = true;
-		pgio->service_up = false;
-		if (pgio->pending) {
-			pgio->ack_error = -ENODEV;
-			pmic_glink_gio_complete_transaction(pgio);
+	scoped_guard(mutex, &pgio->consumer_lock) {
+		scoped_guard(spinlock_irqsave, &pgio->lock) {
+			pgio->removing = true;
+			pgio->service_up = false;
+			if (pgio->pending) {
+				pgio->ack_error = -ENODEV;
+				pmic_glink_gio_complete_transaction(pgio);
+			}
+			pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 		}
-		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 	}
 
 	cancel_work_sync(&pgio->init_work);

-- 
2.43.0

