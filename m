Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462919;
	b=5CVDfPwUkJRM758821PrvxzDLO9W5Ex+txB+XVqbVxNjsdO06UY+Zy937u3z6Itn7Irw
	 p3VWS973gutS5wvjd6o4SGL2osyczpfHmwm7VBDrqNr/n7W2V00Yy9VB8y91ShYA3wMgO
	 +6MnZ0fYzXpSPlPGrOxd30aDcQVIknr93kGShR2Uk71+b4cOSdXBE2SORmZsiMk3oefF6
	 rGqnHG0j8UW+lnt0gpKd5r/2tSW7FgOyzy87wSGWpU1JG4E4/JueudEAJHCx4F6aLW4HH
	 Oj5OMgwknyeQlpd9G63wRsqRxJBlGROx+WGgld434MR/CXb4kKM+1wcMArfIuxS/8Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
	b=MnOL9IvB20Fusc2j+0eZ5oBYTCSkYIy9H8R6RDNTvGevA96AVqK0frvP0p8OBUV86b3m
	 QN0BY4v1klySNmw316A1/sXC/gVo+IzNQ8MuEtBaf2VdCnxt0k/eN4MFFgHLNRiaAKdPh
	 5yb8y7Ll6b5Nj0cAwtBAvBWpeo6Za3b4+ZmYnYhsXD5XQ2ufg/bfr6P8kPvRgrvr3Rmvi
	 nPBgSLPJ06xUuncL890jrXzLcb1/2lmfihbUE9K4qgI4MmDL7IxbSv02dRmVN0krXp2uy
	 yGguiE+bEbMOUYe8qDRJzFdHO+tXgxvbqSAECvLzrYbM6Zz5P4z7SolngBC1ld6mabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWXDC1Tj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbXDzD8s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7354A606A6AA
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7354A606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWXDC1Tj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbXDzD8s
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6Z8G854769
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=; b=XWXDC1TjLkeVj5eL
	vBlY3csLT7FlxFmpgL+FW6wnwyDzceETlvFWc8FmeLfWAofh4fdZS4rGJePtBG33
	gPg+P2pn3cyUaADe+OEwbWNWj+uJKDa1Tqt5SQs8PhNiTD2N+s97ztvljAr/cXR/
	EA70t9j7lfl5YuOifH7TKhwyirmf5tNKsqfq8CrbqHRTfHppsCrIJ8BNi5q5hYRI
	pxo57XVNKj9YlFM4Qv5qRH6MrLZM3QAfWwTzPgRKeIxgkwjZVgrYaaPualbZKQW1
	qZE41f4X4Q6E5pZhGF8a1+TA5R+425vzzcSptWa9THPnF4dJdwyK9oucSP2WwuUr
	lBmF2A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so51929585a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462918; x=1798067718; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
        b=VbXDzD8sOeMseDGjWTEaBB/9wL/v20tsRZVfSee/wTgAOJ1DinMYLcuTqVqH12ZCrW
         hHHJ75c0AzeqbGHgFdBFRXhE4M4sp9lRy4WzKzJlmAvJ84N2z8lOcaF0+s11fC150YCB
         iK+TpN65DpSCzZn58Ingkop4EOwnYmIqdtKnX9zX1tCjMnIYFYTY+chfsJ5HXUfYEAlJ
         7ja8nWC6+QGvcwijj+TJY4LXWFsSTPhzkLJgXm4cKJ9M1TLgGAHfLwgCYgQH2Bjfq96Z
         cqU9nM7zPfwu7y1OjdaUk5KW8xbAQTTHcwCzvHMGuDh0uvAjEn0yEaFgMwfLm8wOZNtt
         KjGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462918; x=1798067718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
        b=QS30I7hkTF+WlejrE6vTVSQ0q21AjXaULZ/fLQMOGXByS9pEcusAyI4sjf5p0oTYau
         XLBOh73zurkw0UN4kf7HG7x1b59x5yxeNSfOoZ2dhBNRdf7a53MXzq+X/zzHPJlZcsWo
         yZbjwKGgUmL66ec3IXpS3C3gHFJI5f+auaIBefKchuHU3OnIKlh5UorsIHC4/PoOVnyu
         IEFOsW6Trs+TPJMradORh1Gt7CNCecdnCSLVBA7RFKdF/HNM8DdeidwdwelsVi8rkprc
         F5yxuMKlVu6cAo4UbpUGt7D2UaTfD/5resKC6JQaSexbwZ33Q3adhWvVq5zTwkb3r0V8
         m02g==
X-Forwarded-Encrypted: i=1; AL+hErEt6X3va80UHu0CT0pb2Xe8aS7zRtG1YCtBrXC83Y4nbOxr9QqKaPkLbWxhol5FGZLe3gg3xgihkh6fmAnI@vger.kernel.org
X-Gm-Message-State: AB4q+uGXfFNGC/VKjs3SwHJCqTR+GbSeJDtSYqyv439VED1QGB2U8fe6
	4+PF7TUt2nn6tbHcmBCCW2H50HVy4npBENHkg1/t/SOxGIHTOwJ5cuojcL8wOX/ZGG5Utw19j0w
	tb+lSmm0Dd7smQYNgD2Wpyw/cPXLc9nyHkG7RTwxp2cQEeG472XBqqVS17czM8tyRWAcU
X-Gm-Gg: AZFdTZcMOZahdjozWOXon4OhUZBHRIOT9Cg/7r5XzI/sycqdIncEyhzPJJx2ylRpRV8
	XlVNmZgCutTiPkvCeTL2F1D1rJDWjNRXSLBTXl5953KQpP+8sHJi+kXp73Udmkc7rrJej6QKJrP
	BHDKXdunts0nfC3bxUNRIHMOUf7kfMTLfwndmhLxBOTsqP3aDtgs0zrHoN4hMJXnp0/Drr9aQwX
	llwHHO1giHX+MdmzqGQE5Pdy+xqBDxA3X2SC+TqhXM7nEbMFPexTMB4JKji7MyLPrJymo8K5YAb
	+K8xsY4wNA6iJkFnk9a5chWZADZ984nJRdvn98/K290eJdARyxwTgz7P+TFnBlsDIBKsU+NxeJ8
	cxQLL+3/plZXXMYwRMjWkaILibwPgOAPrVXVYTnRrEV1Wq337kfSe2ceczLBU/b1BhNRxGZR2Ox
	taa3Ud9pGYwZRmwpXEdMfbLVaR0ASDT0dNHByJRvt9mQN9ECnzuMqzFgl1QOPbGvniR+CKmoud
X-Received: by 2002:a05:620a:2993:b0:94c:1c17:d6a7 with SMTP id af79cd13be357-94d80ee68a4mr703837885a.69.1797462917611;
        Wed, 16 Dec 2026 15:15:17 -0800 (PST)
X-Received: by 2002:a05:620a:2993:b0:94c:1c17:d6a7 with SMTP id af79cd13be357-94d80ee68a4mr703832585a.69.1797462917100;
        Wed, 16 Dec 2026 15:15:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:38 +0200
Subject: [PATCH 07/27] media: iris: recover from a watchdog interrupt on
 Gen1 firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-7-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3323;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AuZYnc76+8f3uiGY+zwoWbLtwWYPr5AA9hMsi0PI3+w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtkFJbk3eoz2L0PvxYdlmnj3XSlP4g8t64tW
 wDCUjC4jxGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZAAKCRCLPIo+Aiko
 1a4lB/0eshgKiZVDQRgKYu3qzkBa76o1nv9zd2JsIgogJB07F659KaeJfvBz60cEUEeIT+9rEEB
 hj9pkx1bxBX1pgR5r3Zdan6i4ID6dzbyTCgvrRaBKeSABgI2p7VUFBG2RpAr6iwqVd/W6M8omEg
 N1E3kfG0yEqr2H+H9Wt2kPX4kj/vC8Dkmq1U4dCbCjKVmI6uV5c5Ms+1cCt9LHQskSaJkm1I6gg
 ZbwkAVLNTTm958n2vy13KtTSSPeE/Lr7FGRu/n5M/4Ejvr3iyOsuFnJOsF+R3Lf75tDak+BOCbk
 2ZJpb8D1fo1XpLus10xBDJAl4CFpG2ZE9uT4vRparcuxdsvo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hEIguSIBmuNqNX6h1swI_i17dIeSHNss
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXw0QQieZj+n2V
 FsLmSuraCT4qAjI4TMPXW5cOuVAHEl03jcFeZJ7iCJxMIygwHNwBpMkHBqChlSbDFPhY9g3dwSO
 QYMVBErAcOeqe4yPgVqpzbAPCr1BEag=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b86 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=DiARUoLsgK0PuNdNKKwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6LOBVptjrdsJ
 f9lWoMHr2eNu3bGaz600VEMULhFhrJaoaSuaa+4Cdq+YnBhn0OSPsfQ1phXsA/MzvPcqj91XP/P
 erFQw0C6bZZHXD9fKjpJENcMwRYG20DXDbms2E0C1efdRK1CnU7E3l5jZRC1GXlBVLDaaKyCYQV
 VAh/YPIAS0HLsjo/+AzHmrzYuWv8aaltVivTU+yL4FSMxCAldjKUZA69IX8eh8uV8ZDNdRUZv3f
 HrIArKCFqBIAMg75yOdLF25yXcrGPItkkaN2T7Lpz57ur98+YYW8t9Bbj5ku4NaITEiExg+uoTM
 kUOSI7SoOPxI5mjYx+lWTOOT9mrcCNESmhsxnRxXljDwjoultQdndO/BxCUt1tAAsP8V8RT2d7r
 TKAcOWr/551b139eo7NsD0vwAIYkHoVAMFRPwuVrDojTtmNxJSua3UHymrR1YGpNA0zShRLysFQ
 m6a+QWiOpzTjIuoaAcw==
X-Proofpoint-ORIG-GUID: hEIguSIBmuNqNX6h1swI_i17dIeSHNss
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

After a firmware crash on QRB2210 RB1 that raised the watchdog interrupt
instead of a system error message, every later session failed to open.
The interrupt thread leaves the interrupt disabled after a watchdog,
expecting the firmware to be restarted, but only the Gen2 response
handler checks for the watchdog and starts the system error handling.
On Gen1 the core stays in the INIT state with its interrupt off, so the
firmware is never restarted and every command times out.

Check for the watchdog in the Gen1 response handler as well and handle
it like a system error event.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 28 +++++++++++++++-------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index d384d4a5c28b..ed1b818adfea 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -11,6 +11,7 @@
 #include "iris_instance.h"
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
+#include "iris_vpu_common.h"
 
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
@@ -216,17 +217,10 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 	iris_inst_sub_state_change_drc_last(inst);
 }
 
-static void
-iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
+static void iris_hfi_gen1_sys_error(struct iris_core *core)
 {
-	struct hfi_msg_event_notify_pkt *pkt = packet;
 	struct iris_inst *instance;
 
-	if (pkt->event_id == HFI_EVENT_SYS_ERROR)
-		dev_err(core->dev, "sys error (type: %x, session id:%x, data1:%x, data2:%x)\n",
-			pkt->event_id, pkt->shdr.session_id, pkt->event_data1,
-			pkt->event_data2);
-
 	core->state = IRIS_CORE_ERROR;
 
 	mutex_lock(&core->lock);
@@ -237,6 +231,19 @@ iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
 	schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
 }
 
+static void
+iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
+{
+	struct hfi_msg_event_notify_pkt *pkt = packet;
+
+	if (pkt->event_id == HFI_EVENT_SYS_ERROR)
+		dev_err(core->dev, "sys error (type: %x, session id:%x, data1:%x, data2:%x)\n",
+			pkt->event_id, pkt->shdr.session_id, pkt->event_data1,
+			pkt->event_data2);
+
+	iris_hfi_gen1_sys_error(core);
+}
+
 static void
 iris_hfi_gen1_event_session_error(struct iris_inst *inst, struct hfi_msg_event_notify_pkt *pkt)
 {
@@ -779,6 +786,11 @@ static void iris_hfi_gen1_flush_debug_queue(struct iris_core *core, u8 *packet)
 
 void iris_hfi_gen1_response_handler(struct iris_core *core)
 {
+	if (iris_vpu_watchdog(core, core->intr_status)) {
+		iris_hfi_gen1_sys_error(core);
+		return;
+	}
+
 	memset(core->response_packet, 0, sizeof(struct hfi_pkt_hdr));
 	while (!iris_hfi_queue_msg_read(core, core->response_packet)) {
 		iris_hfi_gen1_handle_response(core, core->response_packet);

-- 
2.47.3

