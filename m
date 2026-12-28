Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447462;
	b=XeI1qqnR6xbWjMsl6POrtfoATPaDH3Fnu/3gNPHWzm29iuz6hbfapupOmvrMphAslSkd
	 RLvdMPsEU4Wr8UVEy+1FKeKQ8+K5OTD0Kho3SkJUC2SGZTZxdogQjfkVnvs+Y0q/zLard
	 8wbKNfD08TIz7/tQwHV4si39YCgtw6MMLP/YusELvw63Ajx3A3rw2SDbgf0saxQLczVfJ
	 6wuY6DhFpnztvA6ipuAQUdJLhd2r9n4L62JHLUFXR9Sc0D5+hMPQQjaWJTvSGFM2M0mnX
	 Vwyx8raBC/8MnsZ1o55hTtOQATAj3Uik3klPQNyfnE+79FQhtLyW7EH1OrlXZOD6vXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
	b=iK6S/AZKWRK7F/oWHZX9fzuTBAVgp8PeiMB62uhCCzbDr7zYYwTGdaKp7wGcJDdNDswh
	 WcYoKkMox6fne7ecCZPLXn9X0+pRNFIKIZ7xfkWXnYbKy66kgNxsmmrlMssBNxRIsNHMC
	 BAPru7S5hDgh0HphDBEtphQXbWfhzJJgMKp5FlHbZA1N5zSiQuco9DPG2sjIow1ebbXMa
	 XE4lL4T6ItEIp0Cu7QpxdQq4w119q+GwNkKr9xT2xD4KeMXTJS8Snsv41fj6ze4ZUpugt
	 JGS0w3KcmRExie5bzt0DsRdvnuYMGy9Mc00Cpv5E6Ophq4HXhGbuG2JF2pbap1rG4Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJxmLK80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SZkD2N/s";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AEE606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12AEE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJxmLK80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZkD2N/s
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pcRL3597312
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:44:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19
	hi0KcNWo=; b=IJxmLK80Z48Eb1rtFuhPqy0K2El5vcX94iLtqsqgjO3yEvb5CkT
	Ha54/+XyERC2llS0Owr6digcBDLHBxk7QX/1TVeahim1vF2Gr4OAnVTN/53o6YP5
	MdKz1N3vwYtQm83vSVsd3R0Z+XK4NUQvPf3WeBs7Ddx+vJIGqBbnj/8FCT4fvLsf
	luFFXBkevjXoAGi7774nn5nsQS8cG6kHn2SIqw8fll3T5SrAwbmDmuvEc1QIGaer
	iXQR2ZScz/gQGbHV6j9aFOkQRRovC/W0vLuSD0k2bPZvZbYmwiLcp8cOO4WkEvOk
	MFijLX+8hJ6cHJdByftQwNOiidUBkgd/zcQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6cnx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:44:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38d15a426ccso4308758eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 00:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798447460; x=1799052260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
        b=SZkD2N/sobUrc+miW8ZMGogvqI4/hVzJoUY1cDSYhJr4fEeQ3d/jc2UEAH+M6gf7J9
         DlTAQo5iesac+qc+55h1woz/nFjvADmgrVsE8AfpRtwW9MBU75Xv3dl8zrL1MtC8YaOm
         BWqcCdK2oSsIGseB8EYaBsmmT5C1Il31FK3RZ1+fDuirFQ42y1+wlQAhk69c6xAxcAKJ
         a0LyoXfhCIoEmATBb6jxC6suxHCXT19rWVTi3y1d+jpUtIWc1U/xNRB2EQHAzv0N6UPg
         rhkYpFx/b9YzNMt5quy7RunTEvSSqOY15HgRa5uMQpbjdqjYAPZpwyasA1eB5oAqXpUR
         p40g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447460; x=1799052260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95ml7vXNthD0FA+6pvqPxjc7/mFCllLyt19hi0KcNWo=;
        b=dD1z/bcUAcmGvpD5QGOS3/ncFowF13HSv6/yDSbo1Xlx03AB3iGKp0MOcqGREWUtfi
         /XSJRlo9RkLzpoG9mfJAtHJGKfL6M8jLl1ZAU6in6l6TQC4+OXM39rQsnnC/7KUIjOe8
         e8//MkEb6+Mx/7IsGxpqGXvBuw7kzgYidJsI91/7fENscdvSi9HbCmT8VWrkVYkwLoUV
         7IUaB/TwRfY2TWUc6Fbqx62IA4kHkfi7jGnU47MQ7POFzTb/SN89OfKx5007agMPqqAq
         pK53npscOlfcaY901q9Z7V/wkcjLX/lyZBuySFKxOKpOYUZduV/Lxuc/YN8AwumdCGN4
         3xag==
X-Forwarded-Encrypted: i=1; AL+hErFOUcv6FoyJIx0S6VEzUDKv/eXOYgbk5sAKSxvpvvOcgaqI+oSP0xHONiMK1hTLevR1BqAVYmhs1EAa33xr@vger.kernel.org
X-Gm-Message-State: AB4q+uHfBGpXNlT0yshKHLtX0T2OkHs0fHLZFG7GTj05obeXp584Wcu/
	OvivKpHuuZ8OJelmRbd+CvstA6if2CTI3Uj/bnEtFahcIxlQ+zb6f1cjh937pY2ah9dggF4XxXp
	+0zWLi2DunC8N7EHpexyn6+o0q7ICintemKGsNzVXE7TrCSSi0hdGx7ZlPvNwoJ0T6cpg
X-Gm-Gg: AZFdTZdagkyRndKcPgEu20EgCXbqnIifRzF3K0As0Wm6Wkd71pey+mvnh1lTnloH0eC
	KpdeqRoSyE9tSllHdaLAUKy19Plg7x39gqJ3+XxRWIfzaDx/UyFe7ady/ZxTBZrtAx0XIoTX84o
	EKn5VLf22fm/L06f8ILhmY7kZeIjme4QbWB41u76sqss6EiNobukYdDgX0l6pBlKHLSRhAa8IT6
	mdgOFFOWHka+grxnW7Mke1/AJI2A15KO3a5xpR80M0iQoAbDgSWfGWIBsysZ8tQJTGXVzQoHH7B
	mda25955ZHdMSMeK6TyYKTob4TojkHCyhJGUPm9l0Dc7sy0NIumzcFOzzb2zC/s7oMbCe6FLCYf
	ltkuSuvCNHQSjftK6VNLYXu7rWdzG4XgTzxHwgrGr/WxEtY4GAC1RqvDc2/qMM3RmYVIh8ojsna
	GmB5QtLPGf65i3qNQKBvX450l3R/u5LQOqroRxBinYlBbdO6b6
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr32136831eec.4.1798447459590;
        Mon, 28 Dec 2026 00:44:19 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr32136798eec.4.1798447459072;
        Mon, 28 Dec 2026 00:44:19 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm24969432eec.10.2026.12.28.00.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:44:18 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com
Cc: swboyd@chromium.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] remoteproc: qcom_q6v5_mss: Release the QMP handle on probe failure
Date: Mon, 28 Dec 2026 00:44:16 -0800
Message-Id: <20261228084416.1684755-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-ORIG-GUID: CBJ5BW9Y7vQ0EgtXbrmdJEkUOxX5SQDm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMyBTYWx0ZWRfX3O0vGrYF257g
 aO/ln7LJxoB5hB7Ip5u4IlqHq+DorOsL5GIWF4zrPLyE1rNWeIO7Grgn5tQleOJV5f0JquZ/GBR
 bTEdVKYLf0+XOhKcvHIwevhMjWgoxdg=
X-Proofpoint-GUID: CBJ5BW9Y7vQ0EgtXbrmdJEkUOxX5SQDm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMyBTYWx0ZWRfX30L54afm95xW
 MTPk6TMkwatiywS7e2tHqDHhft48Fqi4/niti5ut1tudb/l8ylLHpQGNbzPA7qKGRAsjHnSruYg
 w6DFokdZvNId/ix6iuh6E2yWrwK5GbOiLz27In6aoMQAH7KHHhJ0/tYZXNOANyUHSYqlppmDllS
 dDzW6VdTSV6mLLUyEtYdTivOP2ZqO7fJmN0wLv1BxobfUCL5qBaWwdAzVfCXhnlNF93Y1wJLV3M
 fXyOiAxdWeLW2sGMLy/nLib1Z6fXXvqP5TrXFYo8eX/RkoTqNuuOMlCuBs9mLmkDldwmREUfm+w
 yCeQIMoIitbIAUZ4qg1EdKwSG30xxCuyLktKmM7S8t5/2ooBrUt9I2YHCG70N9FDfbk2kQq5zl7
 idZPeyD9hSIses2KmnUOKmYH+lgDK0t85zzFXbNbDT9n2f5oewdWIgua55zg75i2ZRvghcBapQy
 mkiLTmCZFIDVAZJr97g==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b322164 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=_OlFNElW-vjv4vAap0MA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280033

q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
QMP device with qmp_get(). The reference is dropped by
qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
registration or rproc_add() fails later in probe, the error path removes
the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
leaks.

Call qcom_q6v5_deinit() in the error path, after the subdevices are
removed. The earlier qcom_q6v5_init() failure jumps past it, since
qcom_q6v5_init() is responsible for releasing the reference on its own
error paths.

Fixes: c1fe10d238c0 ("remoteproc: qcom: q6v5: Use qmp_send to update co-processor load state")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Link to v1: https://lore.kernel.org/all/20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com/
---
 drivers/remoteproc/qcom_q6v5_mss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index 0bb9c26c0460..8302fdab3fc0 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -2231,6 +2231,7 @@ static int q6v5_probe(struct platform_device *pdev)
 	qcom_remove_ssr_subdev(rproc, &qproc->ssr_subdev);
 	qcom_remove_smd_subdev(rproc, &qproc->smd_subdev);
 	qcom_remove_glink_subdev(rproc, &qproc->glink_subdev);
+	qcom_q6v5_deinit(&qproc->q6v5);
 detach_proxy_pds:
 	q6v5_pds_detach(qproc, qproc->proxy_pds, qproc->proxy_pd_count);
 
-- 
2.34.1

