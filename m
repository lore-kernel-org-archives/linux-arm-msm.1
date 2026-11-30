Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032440;
	b=IFRFUbj9L45FMWsC2IqXlOXiVec4UDQgDJ9COS6bkOKIj5DUA351te9EwLibHAlcnfbQ
	 nYtG876uQnP+Sh0WTCgJPHbVGeNw6+4FFzeARFIPrpe6hYr49OLv1eS/A0rGXEq3Uc35e
	 Jr+FXWYPcpnVO4ZqgL818EzlqVeRabeuZx0ZuK66L9Pt2tI+MoWTkZWMINxzfd4AX9mcn
	 k/mWwVqiyZcBBXB2hxzcEaAGHicDYjuZXkVFK+FuZI24FqprIGzXPEWsL+s01hL8A9RPg
	 7w3hB94ovDSOlb+XqU2HPC+3y3SHQNJLPMkESZYI06Tq9YeUIypItkhINGvY6xduS9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
	b=Q/0vzFMT1pIpgaM2fkg1vLDUGiCze8DDfaZmpiQerLmzuo2loYo+nC6xGdth1+jEYBRk
	 YlVrqAxlBCKwjtrVxk2fa1DefOdHF+QSUCC8PYEZMKCHiK8xFo7CLONqY99X1SxNfPNDk
	 8UQkpZztuRo+T7LGcr7qchIz+iZchQXvrY9NH8PRMF70z5W4BGg0WxlwVwCyui6xzjX3d
	 HfevyrUBdiIIoECxIQC3vsH33c9On0HXswZPrxvwb86eSf5EqX5+Q7+EG3arQT6D1oIj3
	 sT/P11GbW/fV0mcwrBgUK+GTdIrR3+W59Vr1HGdFvrNfnSyw/SB93TjCO5KFBKV0Ypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhd2B9bZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVLiRekI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4809C606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4809C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhd2B9bZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVLiRekI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Nl3018031
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5
	tvOqapNA=; b=lhd2B9bZbSuno/YQXg349bQh4WRWmGq4TYnMv9PsBINbdLfWHGr
	oklZy2fmlu/sigUHCiRfZkdUg25cui3asM01jdSegT0IPDkSEvx1jtgmgTYgaT8a
	loS3hHEeAUfOIc+z3brg/9YUF0ylWRwZs/TWYYOEFZwNnzn+YZ5VR1MNWRTMYbnP
	/mIIkBJO7VcL6UI91X2dCn5Z7DUs8HjdNNyDTe/pSpIz5xcCnZIG8695oQdYeWOT
	ecI3P6Xl6U2kxjCekMtHlXvWiT18KR3H/nSltAl2ToBjrQ07uBLbNZ4lUwtEOkTc
	ff6xRwM3HqS0wJDYoMGsKbva1QeNsW9jHUA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph2e4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:53:59 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b59be340dbso1485689c88.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032438; x=1796637238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
        b=HVLiRekI+UXuDdVnQWk0IITOIgyaY/jcrCxZXWLDjN/M9TQPn1zVf8f0cHUOE5x6pc
         lMJzw2Y+k3BQoERl6DOeke1z5FqlaODarYLke/5gyNaNIZZdIIf8g2uCO/rQLvUoaeEC
         uN9oKeikYXq69/35tgkGe5CwLtcG6OqqVaMHuYqtUQHYJSsFBEfdRsN/HnDtMJWuc+dW
         zRMyjTPt/y8vFICCPmSdjgaQHXR5x3eEdP6I8i5s8VrccZvDEwI0hr7Cw7WYcCZHIrE3
         0QeuKotD1o+A3HZBfGbDdO+Bjh657tO5QEYfAsudXiG6OOXGdh3xxGsaoo9uLJWgo/WS
         s9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032438; x=1796637238;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
        b=wHvSrObvepfatQSyPFqBDOJMU7uvmipPwryCKsNzJ1KC0nZfm59NmvN5pJEY6nlM2Y
         CfrMD6sXpQlu82F8MA13FPAn+0OwcxuGLY3w9pZnhkrX3ga1F9DTgEim77OSd2UVFDA4
         DkBRHhK41wc4Vsy0T8UEXqEzFSxjAHcqnUS2cTmnS8lmk6U0gaW92fa0Z0vKKRHtxXJp
         Qd4IEwTqqj9vfJ9b3LbdTfVfc0V4i/Rg0u2C5d5ZFPvup2SBRTSn3BLOCdrS8p83cN4E
         haKn3MI40nhPkFnjlem1YlezhrXqDp7k8CFPGDxAYv/Voh4TkXeKefrUD1rldV1uYSyK
         9/Ew==
X-Forwarded-Encrypted: i=1; AL+hErGIQfhU1tMwkQeaKuIf8aw21QZpAoqnUEZ6yocdJzkjf2CkF4+h+YAAukCwm6Gb0U3/GKsTnXetkJTeSAyO@vger.kernel.org
X-Gm-Message-State: APuU4Z+tNlYslwLpWOk/6G1WVPN8q2UYzsVbWRN2k9fWMxxBFS8FHX0p
	LljuN5nqIhhcudUx0LQopFQEgoGdNLftadQ/zpDTaNcmW5yKqN1dLFM+r90Hhnfo0knMdbAcxG4
	5hdUCYpKUgA0sF2KtvH93rpvNUYqbjH1iYstnaZOwOZLirmIjG5BOtjdGapZMnRTYJD5J
X-Gm-Gg: AZFdTZebgGWhnXBjYGYM5myop4dJQ2uAIvBnluB7KzUCHFiGSNEh5CoDze46sygh9kD
	wJCXrTArf2THe1vte0O1vvfh1h20ASgXSLmGyR95BdcSHNloVp0XTkkFQp1fOICCmlKjEFnlYva
	Bttq138fAFGOyjjEyX372Cp6yUpLVKg1e4UcM9SnhJT47CqSdbPLWEfj10691KKyF8z92Oi7ORT
	NtnGsURZC067sANdtIe/UprY1Kd3IeVY563cW5EDTgR/xW/CYOok0twgyZqzPXkQY2+5Rq40wpl
	jEcmKVUDDXnKLkyWKTAjBzrqEkIELpIM0DkyNRDwFBU6lwHeuxNw57iNKACcAaRRDz2/LBGXzd9
	YzT4nwK2N30XYlaLdKHotnfCgwrcNipToB/tFQIuFrbAk9rVNqAIL/kzQS8dZunqiOUdS99MTef
	dk+yvqXvtSWzVmcGpSyWT/I7y/5Vf28BotsR8Cvw==
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr30628406c88.5.1796032437948;
        Mon, 30 Nov 2026 01:53:57 -0800 (PST)
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr30628384c88.5.1796032437519;
        Mon, 30 Nov 2026 01:53:57 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm71752137c88.0.2026.11.30.01.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:53:57 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: elder@kernel.org, sidgup@codeaurora.org, rishabhb@codeaurora.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in qcom_ssr_get_subsys()
Date: Mon, 30 Nov 2026 01:53:54 -0800
Message-Id: <20261130095354.671481-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: UqmgtTgAE6G03KejbIQhsh0lNX4magmd
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d47b7 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=pnWX2HopPRZ6bC8kK5EA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXzu8s2EUIkcKF
 YiJAtRbswhOjCtjpfIyU30v06L9OGd3HjsdX9H0rZp6b/BoGSYeP1cCVvDWx9bW+j5uMJyUS6LJ
 j8pNTPmdATlPSo4Kfjva2OnVrP3KKzQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8SGIvbZ1h2pR
 F9tM3LjBPv13nOMsyyPTPR7vrAsh/ExCE8YI18mQYDWSfi/flFlbn3rssOjXRILlAmIzr1tLgHc
 JmpmJp5L6fy0Q4fG34eUjVrgyTmLVRRyX6tKBLhEdXCPrwY/F33v0eJdGQ5+vPCspQKB1FB3qUv
 uuwdVuZcEbLqEwE0mcUPHt/rJjEvn2gylSkmYjkXxzb6pLN0HGlQi9kk8bvVNoAoRtgJbgaJw6A
 yVKp5C2QPa0PAeIXBbOcWreAdG6iJOWO6wcRtCnCpLWq5Vy5m6x2Fqamc7WX52EUo27DxP17nzJ
 +cYB1Xy33GTMhcKzNwJOqK5lXYRuIbqXw2N0nqMFrZW8zl8i8KGAwpu3nJw8obbb5Ief5AcRUAc
 k/TuZoNWAM0il4aTcb1oBkG6r+6RoWrbo2zgG267VAWX+If+7Ntn7GwG2j6td15CKagyavS3ZxZ
 m7tE80lDZeILqe9dpdw==
X-Proofpoint-GUID: UqmgtTgAE6G03KejbIQhsh0lNX4magmd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

qcom_ssr_get_subsys() stores the result of kstrdup_const() in info->name
without checking it. On allocation failure the new subsystem is still
added to the global list with a NULL name, and the next lookup does
strcmp(info->name, name) on it and crashes.

Free the entry and return -ENOMEM when the name can't be duplicated.

Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..2bea0c3a61a7 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -395,6 +395,11 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
 		goto out;
 	}
 	info->name = kstrdup_const(name, GFP_KERNEL);
+	if (!info->name) {
+		kfree(info);
+		info = ERR_PTR(-ENOMEM);
+		goto out;
+	}
 	srcu_init_notifier_head(&info->notifier_list);
 
 	/* Add to global notification list */
-- 
2.34.1

