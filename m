Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341216;
	b=bXgi+posUqet2MPoqzXRybbiLxCmEuZ2xgdE4fXdwIDyqAe74w8u+XHmD8LMqln/JHtf
	 OyQcTFunty4VdRehOTuB2FxgLleBjQFYVu9Dc5ApttWM9iQOH6RU4yPOWRERZFnw7/LXp
	 JEVoKIs9Yo/c6TKcJcOA7NjK0kxXyOXqy8pDcp0KswEk3c7Iq97gz8ldt/3COAN58Xdfh
	 LPte3nheutEWMY6XfwcdnPHtFLNu/e9K5sPytu57xuRRUtNvAXSWBJ02CR97LZhQMu1Ol
	 bb6HJMnG+/TCzgc6IeZP0qAMohjcdh/bY5eFCs6o4P/d+gpQrIitHjuPw5I1yInCfdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5lHlrgcmU29Tzpd/Xfu2GTSqDF3aCS5oEBlfbdhecEY=;
	b=g0WVBz2S33OwAM/F3ZfHRxo9cys7Fks1qCKNhw3r4WmSNT219DUxjcTESjwl0GQSEG4B
	 vEO4ZTc9vhDQwiK7DMGK8cccI0HxGUfXgqxmvtVUal01WEWPqvjVRLRsbSnHFRtBV/3Kt
	 2z9DKhRDimPPBSRolf0/gyn8qJgAZDoTgejqPTgfMvh/eTOR5Rnz1iP9k11qGFojZ2Udd
	 CFa+Co+d2UWDme9GboOhPGUwY7XJ+O5cn5lM7A8pY0yP0eearSp6PjHae0HvYQ9C7ToRL
	 CoyQtIf51JtO+Rx1SYFjWxrKeui3ROWTgyUNqpX2V25rXLNksnS82Y47I4TRKP2SUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6mOSOch;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jeLlvKEj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078B1606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6mOSOch;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jeLlvKEj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0l8qY4020605
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:13:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5lHlrgcmU29Tzpd/Xfu2GT
	SqDF3aCS5oEBlfbdhecEY=; b=I6mOSOch6g/R8E4hf1COX0PWeFMCNS0VnrMWRO
	i+Aw6WoBP760NPgasZYTxVgNcPGWM7uYuJ7nEz2dhnYlzQBo55zMq+demIv2/eyg
	8rLy3fMlI3vBMY/4qgPV27d6UfDt52lzvSk4Juz1KQZc3c/GPpn5BPb/Vlqi+ySn
	x7ykFKjglKaSHMjZCoMW0N3TFM3oR3ZIdhrMutbbGgRYrrDwjNrb1CG6JdW1YBYS
	2Qc7/YgiUeSruiIYyH0SapmstxM2YwpHZYx4/2tpAyod6rdaxxtY7YvNOtBJXmGo
	R2p16cXUJ4M6I+Mpb+oMdvNbo7J9kNC0GcPcF903sQNFdYOQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh1u4p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:13:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37d7so996023085a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798341214; x=1798946014; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5lHlrgcmU29Tzpd/Xfu2GTSqDF3aCS5oEBlfbdhecEY=;
        b=jeLlvKEjG05ZFuatk4OdMHaWKrH3/ZMxV4LMhLZeLh8XDRRBk3bo/iU1RiFZGx+BG1
         uL3X+SlnNbbG6DxX2/kZSvuR6Wh5ZgeBf2T7RwmxoyuuHM3CC1YNldwyLi20uMexIZ9Y
         iytGO0d0yGlzEu6iD0rv0huDBr/Er9Zq5UZUfyyID+XV+kTh040JTYqucWWchWrBz29j
         7L8zKZstIHMEef9D81kkoYjPzvj0GQj4VtRJH7E/XOthcI8s9fAJ94lk33fT2XpmF7AF
         uiB8ePkQEcnuZk1TIle/RR7j8/MNhJt9CcRQ7Zh8Akyl7ldCLf5fwqUtVAbiPNAZbQnS
         eHLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341214; x=1798946014;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5lHlrgcmU29Tzpd/Xfu2GTSqDF3aCS5oEBlfbdhecEY=;
        b=ypzpWVQXGtDROxm+pMRBUVnzxBuH0xt4NAJPZLttYmLyFXqQM1yLwitKLWD3D22spV
         B/Kv9QyPG4qKMuqLNpZAAtY6s3LuUW6IWrpzsd8Z7DeJnlMdPY8/6NSMyOCNaJs1A24+
         CIQBst+bo1xD7KGiusWRZdENnMm6qIyjAkxI3wCJFShgsHZ7XyVM5v83qFWnMitxw8eS
         JBWKzuPMKvQlGGXbdrtorYCY17JnOqSiy2HIn+U+9Gp0tXwyTffPSh+wPUlcbvbZHm/x
         QzRi9/F01UcUqqQlKA1IEQ7v4ZP3wjJy8q+QLog8xQ41xRJIS4MIuD7QmGNoJsW7EubV
         ogtw==
X-Gm-Message-State: AB4q+uEk6KJYQ6eVqRQGsWM4xo54ed4okRuj5ljXBfCR7aPMS7PJx/gO
	2qG1xNV/bSWfnPMLf+VdHUrQJtYu4Bt7uPLwwt5dIVoJCn8cucr53Th1sYg/gD899hS4sinORSm
	sRG1NUibEJvH3mPiZGokpxHyuTs1gpnWbp5zQhkp91z8jXd1++3PoOgNNMgt/xHdBc8qC
X-Gm-Gg: AZFdTZdjb5rWVFHpkjoEsWd2qhYW+Ol9XMl++vPgtchDVZAsjUCcg/ad5U/TA8KRLll
	jREL4WZyc0Fnf6OGW4Mw8QG57eepiDU6Kn6/DtXGQi3iQncwcHJerE7lcpyYqUYC1dsu/lJDg5O
	JA6dbUh75Ruf451PlMULUtmspedMFsuXUl09j9lAFEIxdhbLqjhMhJ+cdJBdCVEWV/qt4Vd9EHS
	XgqnzVFkxMLc5PRIrfW8EmaBvdhw+udSuiBcDOqTlFW4TWQA2QFl3TBKl9gA4RxVbxYAizunYrH
	vY1MIadvzLHHukh1MfJpfrxFE+B5n7lIF19FkTL4nK87bJgV9jtDQ9QqmuWPs1tAkFQ1Udmcsy/
	0hMi3xSi6bJemiwSGEPpajYTWVPzsYYQLXdmqDpB2mjA48JToz0cuWtSsLXRyqT3HCn8VUir+P0
	oaijE0hKrujtLnkOgwc6vEJ1PzwMexfu4BZnLxkakyekpRVZy4BkOU5zDmFn5oZUZ09vtFpuqg
X-Received: by 2002:a05:620a:2981:b0:952:acbc:c0c4 with SMTP id af79cd13be357-956292640fcmr2785591685a.9.1798341213975;
        Sat, 26 Dec 2026 19:13:33 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:952:acbc:c0c4 with SMTP id af79cd13be357-956292640fcmr2785588685a.9.1798341213328;
        Sat, 26 Dec 2026 19:13:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c03f7170b8sm43232751fa.38.2026.12.26.19.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:13:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 05:13:25 +0200
Subject: [PATCH] scsi: ufs: core: reset the device and wait before retrying
 link startup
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
Message-Id: <20261227-ufs-link-startup-reset-v1-1-8e5cc57d7483@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFSCMGsC/yXMQQ6CMBBA0auQWTsJbUhRr2Jc1DLFQVPJTGtMC
 He3wPIt/l9ASZgUrs0CQl9W/qQKc2ogPH0aCXmoBttaZ6ztsETFN6cXavaSy4xCShnPvTMX37k
 Q+wFqPAtF/u3j2/2wlsdEIW83WNc/3n/o1noAAAA=
X-Change-ID: 20261224-ufs-link-startup-reset-87619a46cf7d
To: Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2526;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=pJw8a3AybazyhGuhEBJghIv2Mt7uvIKpViwaAzK+PP0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIJW31/HYuM1+S7Z17JQx7XkaLv65sXiVTVfg
 aZC7KkH4dqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCCVgAKCRCLPIo+Aiko
 1ZXOB/9db4VwopaVSXygH41LnFFcg91+oPFgrO0X6OQlOqw/b+WU8NbA5G/Q/y+p8wlaPl6buJJ
 VIa4bWn5hYhNb5dYsc6x4siVe5eRN+Drh9oGZ5mJ6yVJWBxnz8R8GnXm48WH0aqZHSlS4hp+OKM
 a1q08dLo8QsCWhW591ghEbBsc+/pR9/WLtf09CdTHCZjBLw3wJD0mSglf39T5j9ijo4aYCOVOkC
 byFI0vdyzeARypxc5lmXXRAURn3OvtWNQ+Gw0GkiUK/lZ1+0MXUFE/fVzIysW1h7ZPZIOab6+MN
 ZCCvgpDk0FHgXwcWWZBE1IwgtuybbfMQw/LNtbaYLJU5zDRc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfXwd9Iow//VQZM
 uON9eexQfMm48GC9rNJqGJvyIVFDsDBM24CcHsJ8oGY5zTeNmu0yVa7ZX7sE95z5gPt7C2VcFCd
 YXm7ydoP/xLp6WqdZwjRqtiMiFKDihpHs0GeUo8mbZ6i9Q5qQADMy/Mp8FIrgQe3jXF8cym1ctn
 UkYhbZeITC3OKoW/mGoFZ7BeFh9WfITWbqypuyhvVnQL0B7K0Au6Rrb/cv8mAFQ0hrAQ35aX7sW
 ZQ3AopwS6IP5xrY8QglIAjGYgMYlrEYleXk407zqorFTEdIjUkfWwUndDSjLHxguz2nUS5Coqbc
 m9NGTRzwqAyaOBmajGo1jCHwqr+tRLcV0jbirXwG2PlQuPmlMepf57tK8mm7CsSSH1B4pkd6DR1
 9i85yhUHCzCs+ZRn2IWahzCgUx4dCFdJPcFyWkvFPHWZEb0WgmZWCrwRIePhrLLoW58mb33mHHn
 VR3pjHD4vWg1JVx+j9A==
X-Proofpoint-ORIG-GUID: P_3N7Toby0G-kK4Jg1rfjB2Azn6BMSpv
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b30825e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=WNSqmTEo22FyrdwiDkgA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX/yE0B7VEYOX3
 KebO0sufDlXxDUVujepFe3x4HdWqSnuTw81hPqdWU1DGdpe0R85mm8LBKMTTAwuZEbeGMaCW0wv
 57Lu3+izmRSZYfp9mI8We0nrN8Lh9NQ=
X-Proofpoint-GUID: P_3N7Toby0G-kK4Jg1rfjB2Azn6BMSpv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270011

When link startup fails, ufshcd_link_startup() retries it right away
after re-enabling the host controller, without resetting the device. A
device that is busy recovering on its own fails every retry within a
few milliseconds, and the probe fails with -EIO.

This happens on the Qualcomm SM8450 HDK. The bootloader leaves the UFS
link active, and clk_disable_unused() turns off the UFS reference clock
under it. About ten seconds later the device stops responding for about
half a second, and resetting it during that time does not help. A probe
that lands in that interval leaves the system without its root
filesystem.

Reset the device before each retry, and wait 200 ms before doing so,
so that the retries outlast the time the device needs to recover.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/ufs/core/ufshcd.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ff3a2bc49d86..176833fbf7ab 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5371,6 +5371,8 @@ static int ufshcd_validate_link_params(struct ufs_hba *hba)
 	return 0;
 }
 
+#define UFS_LINK_STARTUP_RETRY_DELAY_MS	200
+
 /**
  * ufshcd_link_startup - Initialize unipro link startup
  * @hba: per adapter instance
@@ -5410,13 +5412,20 @@ static int ufshcd_link_startup(struct ufs_hba *hba)
 		/*
 		 * DME link lost indication is only received when link is up,
 		 * but we can't be sure if the link is up until link startup
-		 * succeeds. So reset the local Uni-Pro and try again.
+		 * succeeds. So reset the device and the local Uni-Pro and try
+		 * again. A device that is still recovering from a link left
+		 * active by the bootloader ignores the reset for a while, so
+		 * spread the retries out.
 		 */
-		if (ret && retries && ufshcd_hba_enable(hba)) {
-			ufshcd_update_evt_hist(hba,
-					       UFS_EVT_LINK_STARTUP_FAIL,
-					       (u32)ret);
-			goto out;
+		if (ret && retries) {
+			msleep(UFS_LINK_STARTUP_RETRY_DELAY_MS);
+			ufshcd_device_reset(hba);
+			if (ufshcd_hba_enable(hba)) {
+				ufshcd_update_evt_hist(hba,
+						       UFS_EVT_LINK_STARTUP_FAIL,
+						       (u32)ret);
+				goto out;
+			}
 		}
 	} while (ret && retries--);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-ufs-link-startup-reset-87619a46cf7d

Best regards,
--  
With best wishes
Dmitry

