Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057895;
	b=l+ena5YZVG+ka9IrEsirl4NmGID4LPveEYOO4uEdIvLXQGpep6rBVxRTXniQvtFh4hx+
	 HPvC2hfBhlsYLLzbQvph4ENVsCR1ihNGMQ4DTc3m8bJ66nahbprr5vEjITHu6XXw1A2r2
	 DFbS7BUmxdEnPEmcwZl6rjYayY33YMj7aS+BMhPFbBZkgFv94LLAF+a9TaG9FPuSlC3rf
	 zJ30E8F/HgQxTWU6K98VQi6bjwRSyFenq3Z30Q8Oc7grykrtb6t6Bz+uh9l6k0x3FumUy
	 dH0cV1oacFOPON8BFN+Qu0LITIsY+Fx/SafMIR2Th93KV/WYBuPHqkyFyIJ+2G+n2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
	b=wr82ScwWKdfzSQQgO3gj086Hv4Kzrw3EbbY5j7ujktmtT3HjnFNRaWbyAd2fOwWnRtsA
	 6yB/QAjAuWTrc6pamWJAjRC+lImr+AS7cwhrtXZOf5jdCLmB2kvI4kZbKjQnOf0wploKd
	 NS3jJ1pLCGuTesbqSZI03682GzWA2bvazOE9Tmj96Jy/WYU9cb3jxoQe1+w0xkVEa1mwJ
	 qcYB3zF2fkcBBWamO1+ReDPn4py41oKO/uy1XpGBXrqNA9cncN/LUThzkHFJ0E+ViJffx
	 nGB624ZgDJpnl8pxvVp9bOQtUE1p4vwEy7twdRHf4y6FwbVTT9KSMMOaDZ9/8s1YEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqbRR0eo;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D18360A260B
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D18360A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqbRR0eo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1403369f8f.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057894; x=1798662694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
        b=PqbRR0eoeOymrv9uMK6X0bVSfzcwc4RZcxV/7XnNYopN7DfwMf2foBu26BjO31luB6
         VsRnnnBKMWq7/QrJ4nuHk3j1l3YDFLh8y4St5Qf+aVo9tNQzykViCMiIxcYc/JDar0uD
         E5ZCJ6pNYTSx9Y4yo7vdczUeFIs0wU4Ec57QJIunObSSt4jh+o0aMaD1lGB11QPbv0z+
         2Sh7ESDLuOuCltc2ubZpkKcgLf9/+2aR7dmkjVRyQn7ECIz4U+7ifnr5RLdEXMXBM9gi
         8QVBDz9PZYHT5o76hPoV/UN8+WiBwCrkK6qu4zjrKWgt2HPMbcoI9OiOaMirWXaz0nSC
         sV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057894; x=1798662694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SxXqvwvjejDX+KhAI3v63PRNQQ2KsUyz2WgZQYvl3I=;
        b=DDwy6J1fpsiEDhX+AkSNGyBY7evIRQDmv+GyDwl8DlWIZl2lknnpzL5Pv5rt0e5ToY
         CSaIM3jNleTKqo032dWkETKA6qqDbyYQXA0TuB2Odx6y9qxMJREMg9yEKO3x4C4sGMWN
         DoY+BZt+lTjWZsXp7llw82/khMqbAlB85/pU3EGG8HXdozYcjSMnvBAWMJYbOcdSGO3g
         zrx2zHkZ4tb5SJYvDUG8HOJCL1pFbv7Wq55phpHb97Om7cHbuXIPfZE8UEtnPSAMKovj
         taq3Byr+EMBmzN5Qc2Tvkltq+n6PoTwqstqczRGsa31cLydf3StMlC3snwHF4mC1vA8Q
         Xb/Q==
X-Forwarded-Encrypted: i=1; AL+hErFaABzUHbrqQO7x6Xg8Ps8Y7oGFiQ7B8+unEaaB7bCs4Om4RDHu4EnQ5psmshGVpfvLu7NfVkDmScu98CuL@vger.kernel.org
X-Gm-Message-State: AB4q+uEawBCzch0BWRKkEd3Lazp2PZ7gyT78v1JliedMaTfrh8KPjil9
	yYJ8qViLpkZ3uP+JGjS4lwyLaX6RHW3dTUpXMS8STIA1GCB/4lDOgq/G
X-Gm-Gg: AZFdTZfuOKvSv4cyatdRneok7CX7cbdEL5P8FzpxAxkqdyTFLGZZrAslW2+qxcUKsd/
	laqggzTXI5U7YQqopK6qeE8WhSYgAp/PBMkaNKQg2dTL79C96kH/piz2LJo69RoWIQrC0L2w/ng
	8KKBzGiR5mUlGHsDCwaCkBRLZL0VyQTv7jJOvLYnWWYQ+mVOrnQ5r3V70OF4gmu5WQ4R4eWf/ww
	mq/eVNR6KM4psE4vffOf/wAWJnOD3DAlEre61ObTBC2Ek+CVvUgs/bCPgBy+I4ipMQkwJgI93ke
	0+9c/Pla/hvHAVvu76j2DdWmR8iBTKl3TRcQCT9CxGVCKx78MncLT3jHoKYBZvPGggSLk/YbhHa
	Jw4FIUfzeB6KK4gyqUVgdpwcX2lOO3PlsCmCcsmWb2j4AEsTrxPtq1N8et5u4pmEZomRTITVr1e
	g1r3XQ4/quaE9EU/X7DnPywlOfTUg4cruSN34qTFWzjtyiMAC2sVvFFNxgCiWvPm4iSQYY1qqNL
	LqxkPBCbvwhLuaMViAnx1gx3tATg5rk8p68DoSja6fhVsFiVAZRO4HWYbk9V3R8r9yX4PxfC25A
	/VBZhjrMGqKeUPBx7alA1PbkOKVAUuw/FJMNpT7pmcq7rFPkAWLjE3D3SoIghxBskFPKEssrDAW
	RUkc1nUfBwPyHVgYHnOJCm6WTKAZFVmgTIswGCCYNIQMghrhkrA4iUEl2rkZDZOlmIR0PZgKWAF
	d4bQNLnd2ZoKaHqaUImNNxaBcgFR5n4ADfb7kgvllP/xnRCpIzT1/8S+gdPks2oD/It5ArBUtBH
	unB
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr11291945f8f.3.1798057893654;
        Wed, 23 Dec 2026 12:31:33 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:32 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
Date: Wed, 23 Dec 2026 21:29:55 +0100
Message-ID: <20261223203117.1652562-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

The CPU devices own the CPR domain attachments, but the cpufreq
platform device unregisters cpufreq-dt and detaches the CPUs. Without
a dependency on CPR, removing its APCS supplier can leave cpufreq
using domains whose backing storage has been freed.

Link the cpufreq device to the shared CPR provider before attaching
the first CPU. Check the supplier state under its device lock so a
concurrent unbind cannot race link creation. Request a new probe when
the provider returns.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 74abb3f47081..0488cceb7ee1 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -22,6 +22,7 @@
 #include <linux/module.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
@@ -55,6 +56,7 @@ struct qcom_cpufreq_match_data {
 			   struct qcom_cpufreq_drv *drv);
 	const char **pd_names;
 	unsigned int num_pd_names;
+	bool link_cpr;
 };
 
 struct qcom_cpufreq_drv_cpu {
@@ -471,6 +473,7 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.link_cpr = true,
 	.pd_names = (const char *[]) { "cpr" },
 	.num_pd_names = 1,
 };
@@ -487,6 +490,40 @@ static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned
 		device_set_awake_path(pd_list->pd_devs[i]);
 }
 
+/*
+ * The domain attachments belong to the CPUs, but this driver tears them
+ * down. Order its removal before the shared IPQ CPR provider disappears.
+ */
+static int qcom_cpufreq_link_cpr(struct device *dev, struct device_node *cpu)
+{
+	struct of_phandle_args args;
+	int index, ret;
+
+	index = of_property_match_string(cpu, "power-domain-names", "cpr");
+	if (index < 0)
+		return index;
+
+	ret = of_parse_phandle_with_args(cpu, "power-domains", "#power-domain-cells",
+					 index, &args);
+	if (ret)
+		return ret;
+
+	struct platform_device *cpr __free(platform_device_put) =
+		of_find_device_by_node(args.np);
+	of_node_put(args.np);
+	if (!cpr)
+		return -EPROBE_DEFER;
+
+	guard(device)(&cpr->dev);
+	if (cpr->dev.links.status != DL_DEV_DRIVER_BOUND)
+		return -EPROBE_DEFER;
+
+	if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int qcom_cpufreq_probe(struct platform_device *pdev)
 {
 	struct qcom_cpufreq_drv *drv;
@@ -572,6 +609,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
 					    PD_FLAG_REQUIRED_OPP,
 			};
 
+			if (drv->data->link_cpr && cpu == 0) {
+				ret = qcom_cpufreq_link_cpr(&pdev->dev, cpu_dev->of_node);
+				if (ret) {
+					dev_err_probe(&pdev->dev, ret,
+						      "failed to link CPR provider\n");
+					goto free_opp;
+				}
+			}
+
 			ret = dev_pm_domain_attach_list(cpu_dev, &attach_data,
 							&drv->cpus[cpu].pd_list);
 			if (ret < 0)
-- 
2.56.1

