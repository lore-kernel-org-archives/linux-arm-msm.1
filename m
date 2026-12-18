Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594997;
	b=vnRJrqywpTUd3iYvRezrjVm10aT6pUfHO2U7x8dLBYb08w4ZaTaOEfnwpRAzwqtsTfNi
	 rCablMKcpr3OKs6pXLGQLz/ZT/Viwv55UaN6jEkfpNUVxqYI2TW0hOaolAMU2avEciWhM
	 W+T4A3Rx42Iz5hgzoOjZZ4IwPSUjmnS78moy93re+rSAUpvBXTIDfZQhvxUPtDYpRs0R6
	 ybnYYpphC8NCb7hQ0smvPguuhIyLqUzVWyUmCEto9qGCc2q4BfM/qEWqsFwD37D45TTLq
	 9ydlCsO7b8o20b9rLMzkslnJNOv06pgVtCwImhxJbf3Kf6Shzh9sPjClx1JR0FC5JyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
	b=P4w/giP2/Jy2E54FhsPSehHWWRKZMcbyDGhhg/wVX9wjnMNLLq3hMIP+q0UcnE0c7cJj
	 V+y/PJmgJ57LJodHpcNmPkqdHL/z3VSXqswRgjnnAXEiNOsFYYcUSGwXsT+9K0giRBasB
	 Y/MgDokY+C4CqXXTRIqkCoaKkLHq1Rrzqyiv0Soi0uhlfenPrRe+MjanU2OjQfO+1kb+P
	 plJER05iaA2tW9lfq2SNToYNBY1J1M4uAiOUCrMuNHyIW4FHdpNA0HdAfRkT/09BW2f42
	 k3IDgpWeOSC8sZjPjF3jmbZLxIUtMELpARxfvMyymvhQoTpE8FB/Bndt1k/PJxQzKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Lc1g/xxE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Byw/Jj85";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C62606A6B1
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C62606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lc1g/xxE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Byw/Jj85
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdoS471308
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=; b=Lc1g/xxEG6VJ94/6
	bubUtEtRwXV4tvKGy6cMVMohGMwPegtgxQWNUAgTQLMx21Hb6xuiaN0188RUV4Hz
	J6EtKLJt7uMm0e5DeSzdeNvHwZyO1B9zCvZNRQz9UdMJtRosozLYZWn1sysvGMdx
	yb0sdgCTRDvWyUpzgY3Ts61YNBXz4+0Fq+/gH4JDiJZIUfG9F3r/MbVwqhwk9mVP
	bKQXufH/srVod5aMjPHUQlkndwnsm3P/YvfnNJq+yWgbQQOne+hSKDImr6tIImuG
	9+wB/LTPeRQ6sgX3ZKWiya57nmmu1YZLJNHQl+1SYEhGZOtHeRTiVWeypI+RCmp9
	gTG1HA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9tg1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:36 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9493e89d4f9so321928085a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594996; x=1798199796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=Byw/Jj85XfG+KDGy3pfg12vXBzxVq9U13qvGx9zZKqau9T0o8h1cP2yIb3XS2YAVqY
         1aAD6pIfSUhROpXZRFbB12HEkw/0B815Anpn5PokH7AO1/ZKINWRUy6Kfk64dZhfbcc/
         lvW0WSKCWJLKHHkbFVkOcfdvN6zO3SJXhj8f5AN9NOCPy/RHb6Adp7Yv/iZ/pbIIWnCg
         nqWiSi0ZuWA5oNJvbsMY0vZVcSRx1PRttz0h3X3k/fHrVDfFOlgcFWEblx+vydio2FXh
         nTt07NDw5tfofTf+pl1N0/J4pZ4MyfP0oIdRfbYkl+OZE9S203BFomy6GgfmjfBmmsPi
         Gpkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594996; x=1798199796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=GsCh58Uww39CgvPGRIPjbz0EH1UTxGVButNp+2A4WeYwVJkCOunz2hqVS2pRuo866w
         3Bt39n8sXydYkQQesiHp1cSMHxRr5Ay4jwKFd2/FFklcUaoaBrcrsIX3UNtRJRKDGSxH
         r7bukJ0MBwx+73WiCDvvuI9EHf3ykn00v7eVQ4NMMVcA/tzZ+Rf7xHAXsXmUOvp5tiJl
         vHfzA+rEWHtH85D6nRGzoBAJ8wN3FsBD3BSdRLaRPA3Y6k+FoUTXOBf8AslRVl05rNcK
         gRk57YXwFLae2+Fr1zAj2pTCIpAqL6QX57RRfxqvFxo1L/Wzcs9JHEusamH/CnjOmVRF
         SL9Q==
X-Forwarded-Encrypted: i=1; AL+hErGhXFIKkR3eH61tLdGMDZj7R5KaAAyB4vWTyeu1VF85YoDWArlHQaYnvEMAJ+M86Dow9RbA9adeZ6CmKat1@vger.kernel.org
X-Gm-Message-State: AB4q+uGkw8P8V8IGF8f76CBnQqLyKyidqxCcGLFe/ofEm/YsGp0Hu+82
	CNoPgGzk53tyMtHanHzWA6yYQhE9QWwJM6JAnlQY4Lj1QAmPQne62J3Vy1h4RDCXrmlP0bG7GeC
	1HhujKfa2t9cv31AE1+rrjw9uLCv+Ybb1EJBWiD0E91znVTv5Et3qZmcJgx5t62Gbafi43u7jXE
	MA
X-Gm-Gg: AZFdTZdnMZDzdHS1BE7vW/1dFvBqINLkby1ksJGmKiJ5qbU0TAla8+kRrLfyIZgxoP8
	qDp8KF0iVq9DokDXgj0TgUFstcY7osW+FSbu5C5qb1/ief3VG/oYpQkT/V4cKIiDz1ROoP04rSz
	xvbwoYRTcHWZTlKJcmGRDnhuQoIQFGYA2toOmWTjVn4QNRDmTS4TVqGNljWFpVYKjoWqzNiHhqz
	dSorSHnEO9skzy32gLWdNAkEHs2nDJL7Yr288Acgp05075GnwW8RY4PGKoa+LVTU8WGOfkR+yRD
	N8+0AV+TrPvA2W9691ak1z+eNyMQCrXAgOepoRVO8eqrTovbgwMGszUXPKVJAHEJXp5K+DFYTY0
	Gtpw6QJpmEez90BOuzs0fyzvX//pSTafXJVuueWk85vA+Kwb9t68mycw4/aZKGgKSvfJOnPJOFR
	hlTye2p7j+YcN2MYpwSlcFAHyF5swgdUxlVQhJ/SDShaviiKj67sW1NXYN0os9YYr6aN7nLiww
X-Received: by 2002:a05:620a:4556:b0:949:7497:7c22 with SMTP id af79cd13be357-94f13e1cb50mr885070985a.80.1797594995828;
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:949:7497:7c22 with SMTP id af79cd13be357-94f13e1cb50mr885067685a.80.1797594995376;
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:47 +0200
Subject: [PATCH v2 24/26] media: iris: don't reprogram codec power collapse
 on resume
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
Message-Id: <20261218-iris-gen1-fixes-v2-24-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1648;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3WDhpjh+Im0GSDkpL3yxeSkYiFwdH9sCWbXIsvFpv0w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR89V+Nm7ykwuiYmnSPwVu5flVTRanpSTunEE
 YB8W1l/Fn6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPQAKCRCLPIo+Aiko
 1RExB/9gkQRy7CFoNU+uUMoQCT5P0QTpC5c1EUCMaczh8wD6XOSJTxDz/80nN4nuM86upSjNHB4
 bVO3YVcg2fDpirL0SH7K+plaK3hL+Sdt01uvuFqkXp7BLFpfT3sgFiwvxGs7QkVw46RIyMOwU5d
 xzlIK5FLTdBJoszfV321Mh7+HLA0gUr4T5y+uDuy4yxWOAtFHWQN1O59iC48a8SSHKwLl3WbTwB
 m8WVBChPu8Gru0tHg5CIkaLMGq21TxFcOFE6/zFXS7EgsSxzICaaZ7lsYVly51SOFshNkqjb5B3
 MIKxtIjr7TLzwPinZBCmT9sAOH7e/4yHzpShOYM9t8yBSl34
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1/jgdkn+5Fn9
 yuXMSfOOX7AVEz6k3uEm6Nk/estT8m33/073IDPCrEYM4SRfzN7/LGvf/ATVErTUmktRxaF46IE
 ducf/k+jefQ0t90hmiKtRYJfbPCzxmQ=
X-Proofpoint-GUID: NxdBFN9LGgTfjihtVBMZ9TScIqHlWsnR
X-Proofpoint-ORIG-GUID: NxdBFN9LGgTfjihtVBMZ9TScIqHlWsnR
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251f74 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=oj3awCtuIBH5lvURozoA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5lvSVKJiE1Ud
 0p4sPluxSM7tFfYJJqql9ZtzvO4hxjVxBZaCabdvaJuPArrnE7A/1wRij2CCI1yEYe3flM9m+zv
 SYi+lKdArXpBil1KFUhqL3gs3bP5Lsj/m+Jdkg621MRQg4EAAAfNzWXuA5RMO6alGb65X1WeInI
 GdtKtt7QhCFyojDOEzrzEojwxQfpK9lBwaKe7aAlSKVxAlXvTLakBr4XpsY1oCjRJzCLvNz0Qs3
 OgnBqqDbeeFTPqGS43O7RQ+yA672mrdfOmF7RsfDnup/DjuFkaUZcb8nGUC5jx5+/LA1c88OGbT
 twZfrGh0geIJfn7eUdhjzMXUrktJea0AygWarVFtUzMP15atyjadnr+K8GexfuXTZ2VD+S8MFs6
 O5cAI9TOKg1MCbPbrB/su6y2r4PyRmFoTroHWGyxgQPrkYIBun2bj4ZPVklUHMd7nZre8DhSW10
 CsTG5c2pnnI86u3Tz8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

Each resume sends HFI_PROPERTY_SYS_CODEC_POWER_PLANE_CTRL again, right
after the firmware boots back from power collapse, possibly with a
session still open. The property is already set at core init and
survives power collapse; neither the venus driver nor the downstream
driver sends it again on resume.

On QCM2290 the Gen1 firmware occasionally stops reading the command
queue during long decoding runs, and reprogramming the property on
resume is one of the differences from venus, which doesn't show the
stall on the same firmware. Stop doing it.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index 7ae38a2d1b94..0ae3d28c9a2a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -147,7 +147,6 @@ int iris_hfi_pm_suspend(struct iris_core *core)
 int iris_hfi_pm_resume(struct iris_core *core)
 {
 	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
-	const struct iris_hfi_sys_ops *ops = core->hfi_sys_ops;
 	int ret;
 
 	ret = iris_vpu_power_on(core);
@@ -169,10 +168,6 @@ int iris_hfi_pm_resume(struct iris_core *core)
 	if (vpu_ops->disable_arp)
 		vpu_ops->disable_arp(core);
 
-	ret = ops->sys_interframe_powercollapse(core);
-	if (ret)
-		goto err_suspend_hw;
-
 	return 0;
 
 err_suspend_hw:

-- 
2.47.3

