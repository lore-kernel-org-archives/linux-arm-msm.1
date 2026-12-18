Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594963;
	b=hDOPuowVMlxU7LcKPWuLLwxlHI5IzZdkbSKCc5vzR4XNS2rZx0ZlVs6p++C2wb7GMiMa
	 geKOmrb0h4IgNgWO+280Samqdm3WRcBlSSXHBPab0wbzOUcAedqeGjxtZ+nd7OJ49Qsqy
	 6J3dP0tswKxQYsnHSW1mbxmXVex2WJbkKPk7k78nKVWX9P0A2MLBe6JLNNKqtVTSq7bD3
	 zbwXTHfvxB+HF69E0osh3NL/j35t6I40aVCW4VDmpMZ3Af8KAyoI2ZZn0uK19w0kCu/xw
	 4Zn2m+JuDEBTvVOFh4Q/K0dePPgoFgik69AxL5GTmoeae4mrAP/6yLKpWWUUePqq/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
	b=q8T4Vn+iLb45ccA0JRWC+04mZHCdcrXvbpi5NKWI9Z7TmRatF3YQVw5Xvy46FhRW6uKx
	 lM1Gh2zoMd7S/7dHyGcqSCxf8xDMFKfCLhCLTi8Z7CoL6LCSp0kW3XOHC2voEwYr/LJFF
	 mr2JnXeZ3HICE3wVO+W7OkXTImyxUfoIEsqxYAerQx5mNPuIBIODwPfkSuy3Q/lbrD2fK
	 l5X+aDsJOdr09/0/hm93oyIQTEjtx6sb4AiGj/sG140n5Isr0V8vexfx+aa3ewrltP161
	 Q74GnNOy4ptehRs8tkA5uqR2q2lD9I/M6VdBnlkRsKP+FEweiwMTf1HVL0bhYhjkmvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpOEoFq4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNFvokFK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FCF60A260E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FCF60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpOEoFq4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNFvokFK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg413173456
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=; b=FpOEoFq40c42SXiI
	TGFDV/Q+IlhTbR8RFTe/phR4GrPN3ytoj0hLPwna48QWjLhFa3iO9yU+CRpyGXRP
	lbnaHygAmI2tV0tD3sSeiwes5trZq2RXvoLPRfeKWmLUzAo9/hHuLIjO8AwZXqfL
	YVs2e5TmBps18tZD0qPT4c4LTuvUdX2YPNTzi02CN7NCdPvWNk2tTm1laJCzHUn1
	GoN9Jexnspw+vIAsDLWwU4vdJSOWDa6D67QTUgskxBxb11v/1WpJU3S7lrvcatwm
	E5Mif6ESMx3S9dJQ3VRbPYB8/YuWV2WBiS+plXQXxWAz0q3OVC4LnYUY0WF05D3i
	/vyJAw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmdc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so342375285a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594962; x=1798199762; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
        b=GNFvokFKD4nXqUJyxwUjio0bITARfKFVisf8Je8OHYh/ukirXugf6mWKMnqxlLOe68
         finfJnPAJ0JYY+Na1o6nQLd9ckSTM+ebXJAKnS02um1owexn2AC0A2qvIhI+7kTtuiJR
         B5Gz4E5jOVX+DUJ0dVedCE/TZEPqTyceLwH1gTngG2UhaUgrsmWw4/WS5/N49P8L1p1F
         rRa0ddjC+Cd2pKwwCBYNboIeljfnuQwQ6CpDOUbwkQV2nhNYbqOCC5xqJzBeJAm07vHZ
         Xfm6Ds/KFwhE3JPKkGaxrNb1yP8ls3H90cInS2omJv0DjesNNa8+iuTwqY7XCt2FsD5k
         n1yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594962; x=1798199762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
        b=GuLLQYW868siKz7AiKSZYMybmBcv5YdI7Nr38qarcOgTVDgZehFaWzVm/qpHtWONKU
         goWsp9yAL8orpQ0zAchN5ztD973V5H5cF46jr+ubm51Hjw910fc7ISxWHTWvyQOl3waJ
         b+PQW0CxMBPMwg02pFjArmpzCVgLIcmdcjWAdndgZcytmPtQ2e4/83WfWSsDhPtsRs5i
         jFMK0ZRLxYZhX1peBa917vm2IvsiNK5+MVdmIRovvo9M/mAWnNxxJU1V4VgVR1uJgWZR
         IebV5wUwQi/H42hlPOnWq4qiZnVbeHIR0GpCl5lau3rzD81yNnHMQ8JhChmertwGaGPb
         h84A==
X-Forwarded-Encrypted: i=1; AL+hErGB/brdD8fiUdfG9Cvr8BEirQ7Cr24QzeE4ojT4JmzSJL3LzWT3Cd0a4Yi/Dvmk/T2V5H22bv+FUkBuT/g5@vger.kernel.org
X-Gm-Message-State: AB4q+uHSBNP0awInF0F3gpe9wGhcUdi6xUWkCwOiA5ZCP67NRvU371r3
	rrTKhwn7S1lf5DmPeRcswe5gPO39jL2yOJw01Ud2QpejFTbFA5EudRUS1xaT3mXPSTuU9qgUd2o
	VpOoF1CsaQu+7ndn3bGCTpi286+rJxHmCBdc+rkVZQAwEHCou3xmsrMV5gYieLIh1bSb7
X-Gm-Gg: AZFdTZcHVHKdNbF8oIyqApGw7sKbXN5vnpum1ScuatNpSojE5TsQVyL7mFPHk3Y86iW
	A3BvUh3NDs2ATxQxx+Ru0VaPbpigrKHr100iAgPAdAv67WiD1vmm+gMAK7kZRWr+3O8Q0ADEDFh
	avoaolVn11OSs+TDr82skol5DPhNoNXgM5MWcAYkSUwaREdck7jPPeXy1XUMtHoZLoVl0pZQ4Pp
	1RsdI1ElTCMWSSs1TUogzBPogkhE9Q4Lcvi9aP/VWfMTQ5+d9O3FdM73L8yIkCThOhtYFmP8mj3
	JfuPWy9qCT8RXgkf3Zmm0kWz5R7yGJLEY6GK/IVoTjd8RGRvUj5Yv34QCWK1G5Vi6rz1nTw8CM+
	b655g+WqbfpMvPF+zSqeCvps39cLWp3tD7jimaqFc+ytKoJh7aVyk1A2TdNX5fNbSbewVD5AkYB
	wkDrVXn1tu7lIDclMNR7u0Monv1Q0yvL1NZNoHhbeCS6X/rdOOmsm642Sizarngv7+R9RTthOd
X-Received: by 2002:a05:620a:17a0:b0:94c:b0f5:7aa5 with SMTP id af79cd13be357-94f116212e3mr1033819585a.32.1797594961606;
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
X-Received: by 2002:a05:620a:17a0:b0:94c:b0f5:7aa5 with SMTP id af79cd13be357-94f116212e3mr1033816785a.32.1797594961136;
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:31 +0200
Subject: [PATCH v2 08/26] media: iris: restart firmware that stops
 answering session commands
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
Message-Id: <20261218-iris-gen1-fixes-v2-8-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2554;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=a2v/+GHyE+6q0yzx1ITj3739Bl+OG/rkN18yLL2oweo=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslHzWj4+Uwr0bsR6VAGXSJRgjUjfE6OEOjmDTzhREXSO7G7
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJR81AAoJEIs8ij4CKSjVN2AIAIsI
 dd/mPvJsd5qhAgKaOwHxugdIhaXgSaLaq52xFPyMBModEGX69kvJCj5GpuwgmBZq+o8OBmbrzQ3
 hjwPr5mBfS2kpD68PHNdz0ExRX+1l0mnT4A/GRKh2UDn0/1B1MBxI9QxfWlwCxW0NNNnEoWkuki
 CJS4v61tKxHx9Hq2SUl/1G3Dh7P86gMmLvQdtxTzpfIX14uqRgwa8wnv+AE66tvpKDWvg/WS6SN
 orsrCDT1Q9saPSV9dfDkud1WyqEIgGIiuvwwqGMyr08vZh5LCGoLr62P9nYODSaq1d4bWsMm+q5
 HYB+1mQqhBqjAG2ycxG5NuqTuSsmhBdJDz/hjrI=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: LX7rk86zOkFTVCa5JGWTiGhJM7uFU-2e
X-Proofpoint-GUID: LX7rk86zOkFTVCa5JGWTiGhJM7uFU-2e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+mw4in76aKaM
 wN+/BDfiudN91CdDWsHEHINAhrJE0nqWuVx+Q/88Iz/bCmdZwaG/KEAqvYdvvLdavQFDfldv9Zl
 dSC6VR84Oum5M6B22zUTAAgB1UsDg91ieeNbDdwBr5jW/In0Ivc8nKkCoty+X/O+w8naMs2mJKU
 A5p+M3EnVbEjYM++ZO0HPqqLz5tg5toXpTA1dMZhFPz6Yso/O8+qnOU7v4ub8DQgP6218hKhAHF
 AbAfEs9fVRxoI7hE8PqXtytBMb6ogQXoUrUfl4hff36Kqck7yFEblcNfCGA+s5UxiQDO/EzNyyw
 CvKGCGT3unwrFejguYJIw0mIwX/BE8PsvkjfW1Tv7HOu1BYwASTI/V+hA0H0SZK3CGFJQeai5kX
 Ag3Whv2GMPbjVUDUXeBMk0XMgwoWUVtJjEp2cCGXzp+ROWdE3Vp1/++fRUvvsQYr+FZwQlu7dry
 AY5TQsoh/0TpnzLyCaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8fA1EvP06Ve6
 RGCANRj9PUGzMTQttt2hKVYYkPRSK9jrAEdpWbgAm4Qc3bJ8qKJbtpoUbdiCIJVwM/S1jkYP/kZ
 RJYLw8QHbWETJDYjUIkdV9Uog4VT8qM=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f52 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ah3NbxCbvrdYrf88O8cA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

Some streams deadlock the firmware without it reporting anything. On
QCM2290, HEVC conformance vector TILES_A_Cisco_2 hangs the VPP block on
every frame; the firmware resets the block each time, and after the last
frame it sits idle and never answers another command. With the core
idle, the watchdog does not fire and no system error arrives. The driver
only fails the waiting session with -ETIMEDOUT, so every later session
open fails until the next reboot.

Treat a session command timeout like a system error and restart the
firmware through the existing recovery work. As in the system error handlers,
this puts every session of that firmware boot in the error state. Leave the
firmware alone if it has already reported an error for the session: it is
alive then, and other sessions may still be decoding.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_utils.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index 1096cc4b01c3..e775e3ebf59e 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -67,6 +67,22 @@ void iris_helper_buffers_done(struct iris_inst *inst, unsigned int type,
 	}
 }
 
+static void iris_restart_firmware(struct iris_inst *inst)
+{
+	struct iris_core *core = inst->core;
+	struct iris_inst *instance;
+
+	mutex_lock(&core->lock);
+	if (core->state == IRIS_CORE_INIT && inst->fw_boot == core->fw_boot) {
+		dev_err(core->dev, "firmware not responding, restarting it\n");
+		core->state = IRIS_CORE_ERROR;
+		list_for_each_entry(instance, &core->instances, list)
+			iris_inst_change_state(instance, IRIS_INST_ERROR);
+		schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	}
+	mutex_unlock(&core->lock);
+}
+
 int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 {
 	struct completion *done;
@@ -78,6 +94,8 @@ int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 	ret = wait_for_completion_timeout(done, msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
 	mutex_lock(&inst->lock);
 	if (!ret) {
+		if (inst->state != IRIS_INST_ERROR)
+			iris_restart_firmware(inst);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
 		return -ETIMEDOUT;
 	}

-- 
2.47.3

