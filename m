Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442641;
	b=UEV+ewQ+KuVw2jFh+jJaMHxtIziZCTZIhP7uU1GKNQp3WbVmRSrtSgdPxuAk7D94UwSw
	 xg2c06gK8B41HTCX6JJEvrE7pq0evZBjI9Zmj7zMWtowUpMPmyjASPdmKfE3AO0jm3LBd
	 IyUZnB32qG9fISOsfR571mOZ8WQrJMXv0DuGi2GiJounrK6BLK2qJw7hNntool1wVHMOb
	 40YuUbMps/eU8G9kk9xXlQ8jRA1uqKB7xT1F22DrTjLNj4bEzCdv4kok3jrCy5YXEb3BG
	 PTPDqlCAmJrPm8Qm1bba+BEwjnkJMNshRWKxKbtCGM7WDcB4/vJMaAbj2+TcrC/DJKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M6B0nkINT4TG+aNXlJkjkNT2YH81Rxk0+xDv+LxYfek=;
	b=IKRxhK5eFxJLI19wfDjySfPRoNeMWNjrXdRpCXp/6okwrZYQb7lbFlu2iFJarhwNTqto
	 weR2FxZnMzGvHtpVX/5O5hSGGpcd/NoMOXuyKFbfXcarisKxBFBqpLoXZe0suH3EmcTk+
	 BfQft7GT7jGxy47gkPFaB6uHo5r/KnUUytqGV0BpWOp0YA0sK8JF2uiW8pPrEwFTpj3z2
	 aZV+J5xuzA5MFE5N6Shk3R8HMNL62nmefj/fGFQgMnigJmon/kbGLJyJQ4Q5mgUhGHhoU
	 2BABT9l0ovGDmqx0Jx/v6yLmJexwDREIvqlHn02hpizZAOngpIjkmHACt0K5UANcEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L8l+zJHg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcTWP+bu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1552606A324
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1552606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L8l+zJHg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcTWP+bu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpmgd1467454
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=M6B0nkINT4TG+aNXlJkjkN
	T2YH81Rxk0+xDv+LxYfek=; b=L8l+zJHgEyV4kw97ZE3BfLMVudoeuFmXw5DASp
	wdZ3Yt5PbuglzTZXJEVRk5CDjxN4Mi1OwQn7oLn6kGIv0h0mu+r7qICO3iXV/bwl
	W8cNq4ae4oypOXUy4Zv7P/Se7czTskOgi3tSHjSTwgWygZnjchOiAFdM5kufbFTW
	eKLCJk2qRro99GVo57ccd9/HsZZ/P+lM0z2NSIQZeiVeKgBFFz3nXBWBPSv2HzpZ
	TZr8XI5INfDe8Hh91ptVV8FYyH9AkczpJdAicbpYKcYwLZ+8hRUZTnY+HxWFCNlx
	U3n/Ms7/+c0+s7VuYvj3s+fxwtByxqJU9V2QBXV+lfgjsqdg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1u2y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:37:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56022179fdcso38156721cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797442639; x=1798047439; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M6B0nkINT4TG+aNXlJkjkNT2YH81Rxk0+xDv+LxYfek=;
        b=TcTWP+bu7bqB8/6O3alO/FuT0fObRNaDQDsRuxMo4DDir7JG6Mwk2SPtuM2NGlPesk
         +LeuxN0XtMcWCEagZfuiVINjU+afgKm+5OzIjtXDZd18uQ9HSP6aucF4Y6Y0gwiK/59i
         /kqAjy3qi8IOgOIGqa69KaXdgUfuKbCQoKv1HHKi9mMNl7tYaMbB/YFOhw0SG1ECRb9q
         mJGuaA07nsRbJ3Jwo88dG4OPqmw77QzOTdc/0DJ6RsmTrMo+Xj3VGpKK+L+ro6KFPaJK
         0I7V1esfP0sUFhA+R8PfpJur7M6t+XATf668MCX6Jmlfk3i8IxbCVo+lN8PwPHUxdTaU
         RnKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442639; x=1798047439;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M6B0nkINT4TG+aNXlJkjkNT2YH81Rxk0+xDv+LxYfek=;
        b=ju837j6pxZ6Ncf2Ldw3mjGzonCfY/itPHiX4OsiK48763P3L7qoX7BFmeiQKq84ZKH
         cBx4wIEFGSBgiOzZ1SdkHHEfinNWL0g7ktp5Dy1tYWou4Bz8BrTvAeIO4aDyPIUkTFRm
         J43ofqGeasKpq+ciWOkiQ02kyD3P1t4zVZAu13qntDtJrVJSS4N+ivDURRVaE5tO6Q19
         qqnSeia1yPC/toFLt0W+uMJOo0kpIUehR9TubDWvRuS88wCh5u/mUOAkKZ5H0earYkmD
         +Xgj9NE/69jymP87d/15Hw9iliNvBNVRpPlgj6Zth8jiWrAEYEaDYxtFmIqW+YEBR9aD
         Objw==
X-Forwarded-Encrypted: i=1; AL+hErFA4Ioilm/8O1quThfytbsXaSjU1Htf3AR1JFmD8vRIz2KNE52iuhu8Bm5g7x6i3g6szzBZnHT8JbN7xLs0@vger.kernel.org
X-Gm-Message-State: AB4q+uFNSx0XSXdLnwNFut5iodqy/zJQ4RwdKsBnuFPQ2Nq8z4pVMS5l
	msyIHNhr28BPxuh5NEzxwVEhDN+TEjfcPHmPvsg9vZa6Q3c3trBBfjlXbqvu4s4WO1v3z+keiNG
	Fhu8HVRBHQqp1YZlyOA+FhVf0wAu0zC7HWCjCxlNDU29pF31/ml/i0FAf0GbechnTO9y5MwAS7g
	321TQ=
X-Gm-Gg: AZFdTZd5GfaB5wHGqsY6AioRThsr7cDRDL4UYa4/yynE1d9JSSB7GDv+ITARFRyxHky
	KEznbKBfFdsPXaytTWpLAf+Tmj582OBA05eoMhLq+VSdgaZ68gGCZ+AOtQMtTsGazGbZk3HLSHv
	HbZXoyM9dBwDJETvDSJVUofctJQUO2zdENw6OCobBw8XB/e3U1f8TZu6/tRPnskyh65lNKGZAsV
	Julu0vinKmK+/JEZPaQ1UvUUbh01cFQm52QKk2FW4LWPQJqn5X/K+HY1HgqnGNjGkPqIpGU3t83
	zUUWk6gylwqvODpCN3e79QGY5+OlC8OAwTUz/xsr/57mOqbdc0J/hhhuwa0jNWna9QVxmJdjl7u
	5OzcqQZx318Up3Ykn9b2W2+u3+98CiZLUAl/Pp8N25LyKbiOvElP/Sr9ChIvJF9cYIaRFr7WnpN
	PN03MSx4n4+Qs5z+3uTB6qWrN2WMgi3KBZuWq72vrJObG9AidhgRScmgxaT5wdvipkpjRylbwOM
	+ACfecgnEWLqw==
X-Received: by 2002:a05:622a:8d18:b0:536:7bde:d29e with SMTP id d75a77b69052e-5603dd14cc8mr46237551cf.35.1797442638682;
        Wed, 16 Dec 2026 09:37:18 -0800 (PST)
X-Received: by 2002:a05:622a:8d18:b0:536:7bde:d29e with SMTP id d75a77b69052e-5603dd14cc8mr46237161cf.35.1797442638095;
        Wed, 16 Dec 2026 09:37:18 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93496beasm44533565e9.5.2026.12.16.09.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:17 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:37:16 +0100
Subject: [PATCH] media: qcom: camss: csid: Handle all source pads in
 csid_try_format()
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
Message-Id: <20261216-camss-compliance-v1-1-96a572e44403@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrA2YRC30KqWLZBx1pEbJ2CIE7
 26sy7f4P4FQZBJ4Fgki/Vh4CRm6LABHFwZS3GWDqUyrjW4VullE4TKvH3YBSTUPa7Vx1teVh5y
 tkXre/8vX+7Z8/US4XR84jhM8vv74dAAAAA==
X-Change-ID: 20261216-camss-compliance-573312a3b40b
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Robert Foss <rfoss@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
        Milen Mitkov <quic_mmitkov@quicinc.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MCBTYWx0ZWRfX1+Y/oCIPsmb1
 S9/pvIz1TjjSXkH1qifiwAeFCcAAQb6LBKRhds0X+z+/ZShSgqFhOxW4MpPRhsAm4uNonyO4zvs
 dfydjk3leU6lgptkJ74v2tZJxiCBtOH+7TouYiQBni+GA5NERxiTikpU2JITE4UdP4VCCRti4ut
 RMi9I+CTGJn/t/SrypVKs0h61Zz7TR503DC6Dyi/lJxQaXI9eWOPeClpCsvQPMdq6qBGCaFyYDC
 fpO/bEUOqhkLJt5e3JKHV8aV2pTsxOW9aDKxeOVunnTnbwMW/urjiFMPq6B6H/q5FaIgfGlhbR0
 QBP+VXIp9BS4LxFfB9o8manFBHHRwU0lV00jClYyP2teiIJ0L8icjhvLTBQTAFeCvCGhws/3Ubg
 lyusx6C5UuZjcWEDrKe/ITxQGO82VB16fNlw2TAxvYWM6v4/9Jz2TadWB0mymFaKsGCMEsKGTUn
 EcwjfO1P3faaxfl5fNQ==
X-Proofpoint-ORIG-GUID: gNm4i82w2N892e2CblPe9V4wo_73SUoo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MCBTYWx0ZWRfX6AjwK12fA9nD
 VTyua2ElivgnQ3iESBDtA7arLDprQkgIcucJONls6BloFHFG0wDY0kff+rSoo4zjdAZT8D1j4eJ
 t2PQ5sNkvSUs7MIFB64LXYkXt6NUies=
X-Proofpoint-GUID: gNm4i82w2N892e2CblPe9V4wo_73SUoo
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22cc4f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=IkOlzw6ImNWnIyXv7_cA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160070

Since the introduction of virtual channel support, CSID has four source
pads, but csid_try_format() only handles MSM_CSID_PAD_SRC (pad 1). For
source pads 2 to 4 the requested format is returned unmodified, which
breaks frame size enumeration and set format, as reported by
v4l2-compliance:

  fail: v4l2-test-subdevs.cpp(171): fse.max_width == ~0U || fse.max_height == ~0U
  fail: v4l2-test-subdevs.cpp(448): s_fmt.format.code == ~0U

Apply the source pad handling to all source pads.

Fixes: 3c4ed72a16bc ("media: camss: sm8250: Virtual channels for CSID")
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index e8ecac3505b7..64508633b2a2 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -843,7 +843,7 @@ static void csid_try_format(struct csid_device *csid,
 
 		break;
 
-	case MSM_CSID_PAD_SRC:
+	default:
 		if (csid->testgen.nmodes == CSID_PAYLOAD_MODE_DISABLED ||
 		    csid->testgen_mode->cur.val == 0) {
 			/* Test generator is disabled, */

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261216-camss-compliance-573312a3b40b

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

