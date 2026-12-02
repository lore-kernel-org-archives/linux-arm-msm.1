Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208006;
	b=LCDTR2fm0IZ3E07lFxoy9x5C56Lk7c8Ia5KPHkkDPpmU9meVxJ3/rqF8sF5s/YvPF6my
	 g+5DOc+n7UnSJmMby47hwxnPcDqK8eoXGlQINhpAVqcOyVty67oVMwhZwrJumyz/HDjaW
	 yDATgRlt9ep2pt6CLBjKQvsHleiJAxYubQaCF+tFpNvZs4v4FcyVZftibJNCHCkNm9A+L
	 tS9RPp3Lik0r3+P+fRsup51qhrLiUrJId2pnBNmcofvIl7yhZL48AQoq4yA8YEgby3WgG
	 QETwLmbN0fW9FyL9W2J7QFflwLW51H1fXB7M4VZ6x2LHLh0r12rnGWCDT8pdvgg+c9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JmbYZ5scwNpE+STLx5Nkp0ft59dtfFAf0F2vtemsa4Y=;
	b=5gpaUFZb8H1Vkwq7zZA0WZSwPravmTg8pwXPecXtNx/eRqaA2Yyf1HltSTjF2sXVdqj/
	 883ZEsCuNYGgp6eMSHRrgY9HaQnEK+fC3rxHb6iUH6t8LeyiZTDer+OjZjbZ+zCUzhel8
	 FYVtoHIn4NoI1oI8DkhOx+8EwT3pXf5tS9HJgdGSKbiEQBv88/RImWf1ijjaDN/5v+tGU
	 ExSiygQCRthdTarhMU2sp6OZSDbe9Vc20g1Y4silfzpDd3sChTZ5/XoPdRQDLr607x+nP
	 q9WtsjKtW4qGgsDDhNT3LtBOBD1KAAIaKj+jav2gCXxIR43YOFZKjWJHbEUEuPW7ZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ndj7GUBN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PETnXrkS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2F8606A68B
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2F8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ndj7GUBN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PETnXrkS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pTiT4111442
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:40:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JmbYZ5scwNpE+STLx5Nkp0
	ft59dtfFAf0F2vtemsa4Y=; b=Ndj7GUBNV0/TJQn5GGOScjTLM84ijp0+4hfqlY
	Sx9JbQP8imlhc91D6V0fCs0YROYdjfJBMwGfkU3p+HorfypsFo8TaY2lSgUKo4vB
	fT4OC+RwZxgko2bBD8m0gm1zQfpfDIA7p7nretbPVs9mgWoOA54Q3ML6YHCwg9dr
	snt3ts7vTZfTk+P+IxpOp2R/enzBaVloRZkLXcEnY97l3jeYbFijepcyFSsxvpE/
	suo7rPmcjl6btM0lN0L0ELRkPfxOZwQIZQFVlKXlou4/u5ZZISItUgAjsJBo0lgc
	I42wXw2wbtE5yToXodkZr8nJNtJ6IveNwYJ26xPvDpyg2h5A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkvqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:40:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso19064783eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208004; x=1796812804; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JmbYZ5scwNpE+STLx5Nkp0ft59dtfFAf0F2vtemsa4Y=;
        b=PETnXrkSt6S4z8/f4OiH7itS1YjfxsDU+MOR/v2zTHWOLt73Hi7D3DJ9MO7z1ZVObj
         0BPIXOL9vl2QQxJEoL9YoI/92ZNaw76CdHOPuTIQ7Gqw4uzlki4pjLtsFf7L6Tb86rYL
         WBVRdoI/3r5lLOxSsXSduAZy5MwiijGVAWJ5P+MomzBTDC4tF49Ryf6BO8HhFahNXvz+
         aeMQ3BsT0jJ25VlO+6/aIraNYaRmoHPMRSWNx5k3fYlh3nnlqUJiHgR63GoBvnYZd1FW
         NtAZFq1oaOqGHt4cRN2TcuP9gAxMFT9ZDqrPT9rM4BNzAfyp8pZs6Qz8K4ZJV1GNrama
         MU8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208004; x=1796812804;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JmbYZ5scwNpE+STLx5Nkp0ft59dtfFAf0F2vtemsa4Y=;
        b=QM2Y+37K/x0eT1zguQcB4anqb8JagWfxQuPd6e9yRnPulyX+gc+O6v5LxIvynyxybg
         9QhOFVVEUhGgnebWNjLyDAecv89Jm+MtlLlhvdHynlzjtOJzs1BS2AG3aIfLC/EMdwJi
         kv08Cz5kVZhvXiJCc7FY6f4B+HUFm3LQe099Xqj6O6t8GUF2D6ZiQqWMUq3w4Dr0SCNB
         rghsvx/SLN96U5q4370Apw/PGCdKeinQzb9K8L7aXLHqfV5xRhkDUdHEkwCizBmCaEy6
         //MvBMuxGnkKAzppYDj0ozV0RpV6rn49HDlKZNfja56EvV3NLK8a848CtiWcr8Ukaw+L
         hTFA==
X-Gm-Message-State: APuU4Z9wi3k0vEvfImUdp3JyxM3yWeldPxC1oMksUwbVa2SK6DzC1PB9
	RmqdpHRSt5IOyEn19bZTGG7sFxbUVsbhw21NfO50CHULE5JMVdUZUl3OzMi0N8ER+75P8eR3rMN
	2eKhzqysiY9JiSSvNKasxqxcoTjwJKB6I1hVaJmO2oxLs6zHDhZNUk0Z296/knJE+mTM1
X-Gm-Gg: AZFdTZdh+LVfbTLkBQAIURd9fRu26Tb59e5xtXi01sUeRfbuG/zWTr77dG539iDSvdW
	MapgFdCQX5e5JJhyXaIyK9v77tfP1hHoYwm09PN76tS6qj+szFvyo5C+I3Yrq61bGjpseihxlxI
	HEONXggGR64UhPNgNpDnc6BsF+lxfbiq74/UREPTQwNein7a9l00opxPHmKCTJDRHWdeGHGEzj7
	eZiNcIr3UWA9PfwMEjQk30YE9ghe/gKfx6pNJcD4fycYB9j3zRvK8iPZBcGyxXsJLTXxM/hfSic
	B7FmWI8bedxGhawJdaWcyCvhV4YyEnUUZlXspxXV1NHNAYuHLBhN0Z97KEBigb8QfjhVgJiOm1q
	yt/pOUOrowyqAhq2X/75R9ubYTv3a9oV6KB4Y+D9YPQ68sCOI2fNcXKWjbLVVq4lKqzAhHaeYb0
	zSM3OKgGgJ9FnOfEy2u58AqTAMIndzYlfobADJdZRzcUA+lHYVskK1ebHlRrex3xB5KBjippzUC
	wz8ik7NXiw=
X-Received: by 2002:a05:693c:8211:b0:36f:202c:48 with SMTP id 5a478bee46e88-3857045092emr41460610eec.14.1796208003406;
        Wed, 02 Dec 2026 02:40:03 -0800 (PST)
X-Received: by 2002:a05:693c:8211:b0:36f:202c:48 with SMTP id 5a478bee46e88-3857045092emr41460562eec.14.1796208002796;
        Wed, 02 Dec 2026 02:40:02 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm117505325eec.23.2026.12.02.02.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:40:02 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:09:58 +0530
Subject: [PATCH] firmware: qcom: scm: Register CPU context save buffer on
 IPQ SoCs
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
Message-Id: <20261202-ipq_cpu_context_save-v1-1-49482c33c791@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAH31D2sC/yXMQQ6DIBBA0auYWZdEpGnUqzQNQRh1XCBlwJgY7
 160y7f4/wDGSMjQVwdE3Ihp9QXyUYGdjZ9QkCuGpm5eUqpaUPhqG7K2q0+4J81mQ+GeqnNda9p
 xUFDSEHGk/d6+P39zHha06XrBef4ANyTP63gAAAA=
X-Change-ID: 20261130-ipq_cpu_context_save-d439d98a8fb3
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXwwDu8YN4COKt
 Xd/KGMF0hcLM0e9J1w/9vaRk0U2gmYbGaZzTqAlIkNpNmeBezuJahGIhYi1yz8hlYYwL7gnho6q
 S8lom2RECc99fQ+rtmYH14J40mA9VRF/WS1Cwkb00qyKRNVHAncd6LynH0B4FkkmDaGujc5Z+t5
 VRwoczw0qlIxL7UY2OOnGBsFfpmGEBDRovhQ/jvuuTawehAb6CX+nFbEJp95zLCtMnex34HaTGk
 qB9WkwLBER1mXdC5kjVRwcz/MmzuoeK+Tz+2iG0toPKIPxiWZqy8S7Z070o3o+9k4EhYi6kYK4N
 ZaiCG7OrQu+n2UAKD6BDCqwa3ouI5Vf8/l9YvQ/Wt3lj1azX0uxrty+bxOpqUu7fTDQbPPJ4tr5
 4M1f+oLTH9gTnkRXcj12slOX/wa/C2YD2yusZd8kWxULeNDiQ74QsVsxCH0oha3sB54yyDlROgQ
 ZZxjksLEYXtwzz04aFg==
X-Proofpoint-ORIG-GUID: 7Q15ZLvewrdZ5O7kzhjafaaQ03iwDY-d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX/HMNdRfD5rlR
 N1abU8CKsEsMCivqCdhe5ovZWeeceXLQXP3o0BECGnLjD3V18jwEtHyurNc7HAh5iMk4SSR1ZpZ
 mAQ+VATXnUshLtWzPRTqttTgqDh7OvI=
X-Proofpoint-GUID: 7Q15ZLvewrdZ5O7kzhjafaaQ03iwDY-d
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0ff584 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=bpBRkj5I-Yt_drtihpcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

On IPQ SoCs, TZ can save the CPU register context into a buffer provided
by Linux when the system crashes, such as due to a kernel panic or
watchdog bite. TZ writes the buffer address to a fixed IMEM location,
which is collected as part of the RAM dump. Offline parsing scripts can
then retrieve the CPU context for post-mortem analysis.

Allocate the buffer and hand it over to TZ. The buffer size is SoC
specific, so carry it in per-SoC match data. IPQ5332 and IPQ5424 use the
same size as IPQ9574 and hence reuse its data.

The saved context is only retrievable through a RAM dump, so register
the buffer only when download mode is enabled. On IPQ platforms,
download mode is typically enabled at boot through the kernel command
line (qcom_scm.download_mode=), so the buffer is not registered if
download mode is enabled at runtime through the module parameter.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_scm.c | 74 ++++++++++++++++++++++++++++++++++++++++
 drivers/firmware/qcom/qcom_scm.h |  3 ++
 2 files changed, 77 insertions(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index fa94eaa020c3..4b684a69ee9d 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -65,6 +65,10 @@ struct qcom_scm {
 	unsigned int wq_cnt;
 };
 
+struct qcom_scm_match_data {
+	u32 cpu_ctx_size;
+};
+
 struct qcom_scm_current_perm_info {
 	__le32 vmid;
 	__le32 perm;
@@ -519,6 +523,43 @@ static int qcom_scm_disable_sdi(void)
 	return ret ? : res.result[0];
 }
 
+static int qcom_scm_setup_cpu_ctx(struct qcom_scm *scm, u32 size)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_UTIL,
+		.cmd = QCOM_SCM_UTIL_SET_REGSAVE,
+		.arginfo = QCOM_SCM_ARGS(2, QCOM_SCM_RW, QCOM_SCM_VAL),
+		.args[1] = size,
+		.owner = ARM_SMCCC_OWNER_SIP,
+	};
+	struct qcom_scm_res res;
+	dma_addr_t buf_phys;
+	void *buf;
+	int ret;
+
+	buf = dma_alloc_coherent(scm->dev, size, &buf_phys, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	desc.args[0] = buf_phys;
+
+	ret = qcom_scm_clk_enable();
+	if (ret)
+		goto free_buf;
+
+	ret = qcom_scm_call(scm->dev, &desc, &res);
+	qcom_scm_clk_disable();
+	ret = ret ? : res.result[0];
+	if (ret)
+		goto free_buf;
+
+	return ret;
+
+free_buf:
+	dma_free_coherent(scm->dev, size, buf, buf_phys);
+	return ret;
+}
+
 static int __qcom_scm_set_dload_mode(struct device *dev, bool enable)
 {
 	struct qcom_scm_desc desc = {
@@ -2729,6 +2770,7 @@ MODULE_PARM_DESC(minidump_dest, "Minidump SRAM destination: usb (default) or sto
 static int qcom_scm_probe(struct platform_device *pdev)
 {
 	struct qcom_tzmem_pool_config pool_config;
+	const struct qcom_scm_match_data *data;
 	struct qcom_scm *scm;
 	int irq, ret;
 	int i;
@@ -2847,6 +2889,21 @@ static int qcom_scm_probe(struct platform_device *pdev)
 	 */
 	qcom_scm_set_download_mode(scm, download_mode);
 
+	/*
+	 * The CPU context saved by TZ is only retrievable through a RAM dump,
+	 * so register the buffer only when download mode is enabled at boot.
+	 * Enabling download mode later through the module parameter does not
+	 * register the buffer.
+	 */
+	data = of_device_get_match_data(&pdev->dev);
+	if (download_mode && data && data->cpu_ctx_size) {
+		ret = qcom_scm_setup_cpu_ctx(scm, data->cpu_ctx_size);
+		if (ret)
+			dev_warn(scm->dev,
+				 "failed to set up CPU context save buffer, CPU context won't be saved on crash: %d\n",
+				 ret);
+	}
+
 	/*
 	 * Disable SDI if indicated by DT that it is enabled by default.
 	 */
@@ -2882,7 +2939,24 @@ static void qcom_scm_shutdown(struct platform_device *pdev)
 	qcom_pas_ops_unregister();
 }
 
+static const struct qcom_scm_match_data qcom_scm_ipq5210_data = {
+	.cpu_ctx_size = SZ_64K,
+};
+
+static const struct qcom_scm_match_data qcom_scm_ipq9574_data = {
+	.cpu_ctx_size = SZ_512K,
+};
+
+static const struct qcom_scm_match_data qcom_scm_ipq9650_data = {
+	.cpu_ctx_size = SZ_256K,
+};
+
 static const struct of_device_id qcom_scm_dt_match[] = {
+	{ .compatible = "qcom,scm-ipq5210", .data = &qcom_scm_ipq5210_data },
+	{ .compatible = "qcom,scm-ipq5332", .data = &qcom_scm_ipq9574_data },
+	{ .compatible = "qcom,scm-ipq5424", .data = &qcom_scm_ipq9574_data },
+	{ .compatible = "qcom,scm-ipq9574", .data = &qcom_scm_ipq9574_data },
+	{ .compatible = "qcom,scm-ipq9650", .data = &qcom_scm_ipq9650_data },
 	{ .compatible = "qcom,scm" },
 
 	/* Legacy entries kept for backwards compatibility */
diff --git a/drivers/firmware/qcom/qcom_scm.h b/drivers/firmware/qcom/qcom_scm.h
index cf90a565fdfb..06d750814d09 100644
--- a/drivers/firmware/qcom/qcom_scm.h
+++ b/drivers/firmware/qcom/qcom_scm.h
@@ -107,6 +107,9 @@ int qcom_scm_shm_bridge_enable(struct device *scm_dev);
 #define QCOM_SCM_PIL_PAS_MSS_RESET	0x0a
 #define QCOM_SCM_PIL_PAS_GET_RSCTABLE	0x21
 
+#define QCOM_SCM_SVC_UTIL		0x03
+#define QCOM_SCM_UTIL_SET_REGSAVE	0x02
+
 #define QCOM_SCM_SVC_IO			0x05
 #define QCOM_SCM_IO_READ		0x01
 #define QCOM_SCM_IO_WRITE		0x02

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261130-ipq_cpu_context_save-d439d98a8fb3

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

