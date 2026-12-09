Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844360;
	b=GaOEf83dgX/DvNUmr+SqlmIJq8MuBd58K8o4gMT1ehkEU/OHhDbM5wV5PHw5nlYXfRn1
	 ISX5TVz1nn21RyDkQajPTVp9iOx4lzUHmBqND+svekm/w2vWPGjNe9HiCINTQsScsMWkE
	 oG+NTkXnIZXY51f1jIXtc7Q5aVCY/kFUqOJOiPCJzhVaeRmmb8P3qD+sA9gvPXtSaSCcY
	 IadifNiKNs8h268JOf6fzPx4NbZHAePG8ErAZYPUC2RocLxUwFsFK5db2C1y6arpJCPW1
	 1Rr4PM+cg1/8kL/sDSMxakFWt4ImyNR/K/TVMlDiir1I1l0zs4vwmt732bgy6Id3Tng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=;
	b=dYVTP1cNlwqwQNP0iqtwH90s/+SJGPVD7Qx+4lugzRKWwhEtMG0XG5s8mdgW6ZgegcSq
	 I3BceEJ6qrkQ0y/yVaRJdK9U9VL0pjq5/AG/pIpAgzJXG2q50PStpbbN2tdx3Ixn/GlAT
	 sDCtg1DBT9ODnWJy9UIL0QvrLRbN4XH+YanVytJastXfQN067x68keyDedlNvs1dYcMEr
	 vaDs4xNHJKZXsj51Sp8N311FZ7JMd2SFidzw+hjCZh80eOVXqw4zoCUd0+B+A5JvV6dgx
	 WPBxJ7QaYe1grGl4jrqUX97TKHBLP6HS/2MO4EMpKHzoUDpOe0ImrAnlT6/NuxJAJpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUSi+55i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A++oEfZ+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C6F606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C6F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUSi+55i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A++oEfZ+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9IfAbi008513
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 19:25:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FCuoIVuyeQ+
	B99Tue11amol9a30EwKS8qHtjtE399aQ=; b=FUSi+55inDpwt92xnfthbLfrEU1
	/NY+qA986K5DMRZZmh/Tw7eg2mj3WTIVmSE0fZkQCpFDrk9Yr1FahSmVbXOJ5Rkr
	0SYiVAFl89NEuI08evldf2NDdr4CmrW6NVoL3sXbeKkiU5QKkcuvJdRYdts5SW1G
	9khbO17JG7sD8waVYd7QfRHKcFn8nFnJZKZtUQwnqyLbsbGMqR96/tadgjZh42uf
	CeOB7T1mlf5qYjb6f+ZwO7FYchkSMbKt8fSH2glGczEp4d03XfwEpzN5OlWqPcw7
	21f7HLC4u3XRafgYXUVuLzdsPWn8i+oZT21Z2u4u1jriB0by4YceeqZFxFQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg005jm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:25:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1161443a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844357; x=1797449157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=;
        b=A++oEfZ+1ITO1bCMTQc4atmhbYZ2REYuCCzmExDWxSo7APiRZB59+e/P9ZUXACJhgQ
         zwu2eao+4lESKfDg9nEXVp9fOwEhio5rRMLSXNeFUt+J4ju41fdwls6XR65hSVDkRmUY
         fEaF8zel0q7x51MQybVcCcJdG1WMosksWNO5+Ji12Q3hyms3DdEPv5IikjPI6+3h8OHP
         7ls94JjOJGspvp12wGYe1oS+0NGu7xmPiMA9HqFF074y/FaYPohWlLUNtAHt7BGSvMBz
         AEP4E/ZawMRmfchVN4HbU/atJ9GuKSCnZiXo3sFCmMbq7Kt+9exL8XzA3OXPzZdyTPko
         5DUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844357; x=1797449157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=;
        b=TdCQ/HH+GquULH1iaTDSA/lA2ho2M0MwIvnVaej/LIaMXQPOunB6Dia46L+9e2/RuY
         BBsWu9ruRkvmVsxlly85K3Cjo9x8dKxoNeAuIjhY/bDYSdIK4bDbwCQu9jN7QC1V2BQ4
         SCyUV4QNaVNgtQ7RJy+1icx8KGBj6MVmzcbtkEVVi4fipDCBWSRGXDb3zZVSUszmYwuS
         xX4FIlhKyaja4sl/xTBLDcbuyIicA4LbqVPD1Q0f6z9RUs4oWY7AVmGz+eOiqjSL+cbN
         JCQxHBKj4fbER6x3Wae6StuQdUgbLQ2z9WkDRmAxjJK/sFnBuNYKtIkEslBFZk0J/75F
         OQ4g==
X-Forwarded-Encrypted: i=1; AL+hErGffPq26Dqq/JWU4YzMFKNo2HH6fAHXHM3xgUPxqYDyqs89j5xiSpTQxk4n0e1x49L+2D3xgnCmVkwrItDI@vger.kernel.org
X-Gm-Message-State: AB4q+uGk2UChFXBqRPyPchJJLMkwNI2IDuPUoNZfn3xGNMqd4h6cd1e7
	dqolrFT8Fi9ULm1TBTl8S/Ws9ZXPXt8kPpxryr/t818/Fjykbox9NpKcxxU3zNLOxyV5vTm6Vhj
	7wEGDXXwm/oSOZwBzZAvU9GSlgGwUpqfxBBdogvuRBLwLSg++VVY/rK+TQgr52etdRhGZ
X-Gm-Gg: AZFdTZeFSpdxHJu3l5nX4Xn1xn3kwUuB/gOG24qWDsLdMW9q6e7TSM9S4IZrh/4pB3t
	MN8uelgj0x8UoPn97mRrM/H4iTLV3FYxynluPrAodQUqCwV97RsMU194O96641+VVHJzulVKo+d
	gnrleJ6IE3b+EsqxrAb46YauJeQMGVaIesOO4eNYuKJbJBW56E91FkE2fa8pMCmseT6Dots9BVy
	zzlSgu11LcsmgK9oDuFroM84EvLDBSj7NpIRf3l1ey2kPlHvUVQTGLq592kCwhBo8+aKlLwtRvj
	pjZEQQEerDvJ5mOzZ4cL1fZ9icxFl84PPHtWmwqIcnHrEwpSvS5sQdsFGW5bEDnYSXHHAYhsxD5
	R29mMBSeCsl18Yq/aW4BkzXL7lAuXVZicSUqT5KZmZcPziQM5XZVqm57m/H4dncEb8FHWEDPHiJ
	ag
X-Received: by 2002:a17:90b:580c:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b86f7335demr3694213a91.64.1796844357135;
        Wed, 09 Dec 2026 11:25:57 -0800 (PST)
X-Received: by 2002:a17:90b:580c:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b86f7335demr3694195a91.64.1796844356668;
        Wed, 09 Dec 2026 11:25:56 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:56 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH v4 5/9] media: venus: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:47 +0530
Message-ID: <20261209192451.2978605-6-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: cfMvv_bEpY8XC_ihnRfZzZbEktIDmV4V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1rvG3rLE9f9T
 28Bjsbo+qP3+p5qxxzadh/WjVZK6bXGtINr+lRuwslmD0FGggOsEOmitCfu8kFkFwem5wxuD8D3
 Og7Id/isnbqboUoCitx+qtsYc60LGBUq+pLXa9WfPIkGWj95SseChm1pAaquZDeXjKPuybZE9Ab
 yXPt42mVUo+hKCc7GK7syPbhivYgsZZlIQQ3tMTOapONmyWBd34EEZonyWeSZiih0y3BNc2n64b
 kfS6+z6EaJT92fHqnnxaZnK9fUPnPNnHUXTiFa5WYGyeJV81cvdOkaDKGAFttqt6Srszq7RwvnW
 zl8HTesUTqIJwq0NJ3+syzMnUFBKEtbMsa7dqR3ibUucoOKb5Td+ZghMYvGXi2Ney8SpCSBMkyO
 TsaePdnFoWkwjsPOmUsD5HqMDibsdKuqdxrRrg6NPrZywiw23xm18lARUYF6nTIX96I1yKGK9ce
 TTYP21/7SvqfAotvDAg==
X-Proofpoint-ORIG-GUID: cfMvv_bEpY8XC_ihnRfZzZbEktIDmV4V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXzdkDBVYCDPqY
 W0oxkhnKhVZ5Dy2J5HlY29PLIJYrc3MhJqqWLKQdySkvKIBAOMDy5WYa5Vm8/oYT0OF+7zv1usX
 kIQl1zTIHZ45V6dDcr4123NcBZkjYxo=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19ab46 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VuDNxQijsV4jnZh2Ru4A:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

venus_load_fw() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. venus_boot() calls qcom_pas_auth_and_reset()
for TrustZone authentication, which is the intended behaviour. However, a
new qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Embed a struct qcom_pas_context in struct video_firmware and initialize
it with qcom_pas_context_init() inside venus_load_fw() on each call.
Replace qcom_mdt_load() with qcom_mdt_pas_load() for the TZ path and
replace qcom_pas_auth_and_reset() with qcom_pas_prepare_and_auth_reset().
The non-TZ path retains its memremap()/qcom_mdt_load_no_init()/memunmap()
sequence since qcom_mdt_load_no_init() requires a caller-supplied mapping.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/core.h     |  2 ++
 drivers/media/platform/qcom/venus/firmware.c | 29 ++++++++++----------
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/core.h b/drivers/media/platform/qcom/venus/core.h
index 56a12d7ccff1..f1e852304756 100644
--- a/drivers/media/platform/qcom/venus/core.h
+++ b/drivers/media/platform/qcom/venus/core.h
@@ -10,6 +10,7 @@
 #include <linux/bitops.h>
 #include <linux/dma-mapping.h>
 #include <linux/list.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <media/videobuf2-v4l2.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
@@ -228,6 +229,7 @@ struct venus_core {
 		size_t mapped_mem_size;
 		phys_addr_t mem_phys;
 		size_t mem_size;
+		struct qcom_pas_context pas_ctx;
 	} fw;
 	struct mutex lock;
 	struct list_head instances;
diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media/platform/qcom/venus/firmware.c
index bf830d7d06cf..5547a342d2c7 100644
--- a/drivers/media/platform/qcom/venus/firmware.c
+++ b/drivers/media/platform/qcom/venus/firmware.c
@@ -116,21 +116,22 @@ static int venus_load_fw(struct venus_core *core, const char *fwname,
 		goto err_release_fw;
 	}
 
-	mem_va = memremap(*mem_phys, *mem_size, MEMREMAP_WC);
-	if (!mem_va) {
-		dev_err(dev, "unable to map memory region %pa size %#zx\n", mem_phys, *mem_size);
-		ret = -ENOMEM;
-		goto err_release_fw;
-	}
-
-	if (core->use_tz)
-		ret = qcom_mdt_load(dev, mdt, fwname, VENUS_PAS_ID,
-				    mem_va, *mem_phys, *mem_size, NULL);
-	else
+	if (core->use_tz) {
+		qcom_pas_context_init(&core->fw.pas_ctx, dev, VENUS_PAS_ID,
+				      *mem_phys, *mem_size);
+		ret = qcom_mdt_pas_load(&core->fw.pas_ctx, mdt, fwname, NULL);
+	} else {
+		mem_va = memremap(*mem_phys, *mem_size, MEMREMAP_WC);
+		if (!mem_va) {
+			dev_err(dev, "unable to map memory region %pa size %#zx\n",
+				mem_phys, *mem_size);
+			ret = -ENOMEM;
+			goto err_release_fw;
+		}
 		ret = qcom_mdt_load_no_init(dev, mdt, fwname, mem_va,
 					    *mem_phys, *mem_size, NULL);
-
-	memunmap(mem_va);
+		memunmap(mem_va);
+	}
 err_release_fw:
 	release_firmware(mdt);
 	return ret;
@@ -236,7 +237,7 @@ int venus_boot(struct venus_core *core)
 	core->fw.mem_phys = mem_phys;
 
 	if (core->use_tz)
-		ret = qcom_pas_auth_and_reset(VENUS_PAS_ID);
+		ret = qcom_pas_prepare_and_auth_reset(&core->fw.pas_ctx);
 	else
 		ret = venus_boot_no_tz(core, mem_phys, mem_size);
 
-- 
2.56.1

