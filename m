Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350863;
	b=yu3HNyGJ93Qo1/tQdLu09seIug0keAi7T4Vggw6EQF46ISNbtUZJ2AN56PzwrePMrqIx
	 cSPf4crMgi3/qWwtudIEYmW2U6sLvRoAGaE1n6ItNyFCyytv6hSmzJATtm8I7e1JNjd/9
	 iQBdGXX5eBywS7SyozTGofpIdEEyVuNcxOq6q3EHXEsf+wCIIPY4eeymLlUGjK/57R78A
	 ve2y1yivl8V89DR2V4bPXIvYyMENer1Gp3sdA0tacEs1GM/xprf5jkffx9JQwoTHi0b8/
	 Dpy8ojZBTz/i+AFW17Tm7k+C5cRNX98f0JdD+AenVYUernEEHRc9s8Hpu0/Ziac6ZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RXIlkKSZNYN3+Y26Lu4nhtUUQTX6raWMFdqMGSnStAE=;
	b=qkN294026P1Z5e7RfRZM3Y7WJ/hBozBS+gOgY3oLwQmNANSs9LcXNCTZuZyfPpE1DOYM
	 1UdgrGZ51/70A9+UNNwEPHnMQ4O9kNUFoqiF5U38KGe4lk2ggoBFoNkeSx6wnc6hrGBqY
	 s4apYi7J0gt8rXRuDUXmnST7LuzBmoERhjLGv3Snw31XsKCsG6ZUXawipohXKkBny3Qs2
	 BhOZijqAN6IVSqZYR1f3qxQZatEPvvZINMmWiGuEhUTJMjEj230CZ7spTShMOGGwQprun
	 kwq/WDh9YqjFCUbe4eVb/Nes7MuTVm6d40XMFezOULp4FV8DS/aCieDITMcRRyflFaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPtpPE3D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eE3Du8yD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2BC606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED2BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPtpPE3D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eE3Du8yD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WM4866884
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=RXIlkKSZNYN3+Y26Lu4nht
	UUQTX6raWMFdqMGSnStAE=; b=oPtpPE3DIp/qelQHKCAaaZ7GbuNvX0wxVCaC5F
	OqLk4J5k0xeUfdsVrLMKEHTF7nhcPMrOUvLt5Su1MtTCWqFbEfO3ZbNnRZDhXukp
	9iMsSTeaSWeoJVfg7yhrIqynG6IdXlqo8WxJE+yydzF3GflpQ4Uynt1HFoU96r39
	i61DR9MSjTT/KPRZjDecqLHixXrzv5PbRq+SLEkZQkIjsG1By62c3KtZ8t7KXVLR
	NbuKrZpIuhbooaVE00oMjN+5nIHYhXjEq0J5I4uHAcxda7Kn55pYNCbam80/oTC5
	5EUj4u+1UVo7fjR89wZopp4Y1vJ8Eq/tn0mqtjk3LXPTWXmA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0arvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:07:42 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso688932a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350862; x=1797955662; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RXIlkKSZNYN3+Y26Lu4nhtUUQTX6raWMFdqMGSnStAE=;
        b=eE3Du8yDd+RLqUGNg+E2NqyWdJ+Vf8BF9Gi0flZ6lzbmJ7Zm+NvL/BMGK1ZF3aaSNJ
         epK8ZmpA2iMvbdJz0hnicxkpDnPEKWd63DpAegH9hVISfgY3T2/yDdodF235PUhlzHa8
         IvXUfrSe7KAlWYCvFyRgWlCF3eXsoUX61Zip5KR6FbbBbb1+nQzC4cqcbkaFS1XemaV/
         GD0LLghH+cYRz18D7ZSuGaHo5o2Lh3Za9qtjgHzTGrV5qYBrhq/JIkCCKHVQbWkgaenu
         8QE1dqHWMYByhyfKPk0kUIL+5dSMPFb6DT+S7kxqspPGqC2S4gFK3HD8bKohE/TY9N0m
         HNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350862; x=1797955662;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RXIlkKSZNYN3+Y26Lu4nhtUUQTX6raWMFdqMGSnStAE=;
        b=y3r257O7yjFe8Z1TV0X5k6uW3NIv9Y0huYqYIBlDmxNhC5qQUdT+ANK0tyAr/AAVnI
         EF/XGzInLvOGjPUffM1aqxWwIY23ag5E3TM/y3TbZ+XCx5hY8Rahenb9yzFJgmPNfdl9
         SF1Xs2bci+V9vSMWZ1LlzgHy3KucdMwWGwBfXXVu7zDPvSOQMdzOA4fNcwMR7SaKsFUj
         TfhM3A80p6PN01Uuh0JGLYzOICqMqEnxXibpY+dsaSZFtNu1Bi4UXkiB98XAoqBGcBF6
         J3cosBDMftW/VSNKmTMXde2fp+t+D4x040IVWF9XqVPUBl3feFMzZR7+zgLr01Ps3PSn
         6BCQ==
X-Gm-Message-State: AB4q+uHP4ujjSerBVFYKkgVo8/VL9vNz1oP7btsh8mlT8GTnmPx2CVQ+
	+yC4ikeipb73u2rXkfmc1ViHecNKgXrBhZhuiOQOWNCVo9ryIZc1WFOog7JIXJJKg1EHiNTzkaD
	Sc3ulZAgVlv6037HGaeUPOlK2GP6UlSMVNdbxP69kY+uDHK5nHzHGcj2cxfnNx3pLTzqO
X-Gm-Gg: AZFdTZecdxoztTM9RqaWRCncqOeizZEm5OSpo4ioEyuTftelZeAQOaTsztlQDcYfs5N
	k684hqfw39nP/P+3BNLQlaHrCqa6uDfaIKwAyyaRh4qJOsw4WbHnPFRDJee4DPN6Mggfw/V2WZR
	4lwKu3Nfpaky+be6dgscA8qYlQtSnevSTMpkM5TQXMVBtxwKUeTl1ygxUTWqDoh2LhMmf6UG+HL
	mqFBfyHgD378i6P6vDa0VO3m2MYUJIN1XpLucFJP4SwxtFeVnfPWLeo/JBIqI9qTp6XLJlktfFm
	+6REdztPfZCCkZzmw4CV7q7Et9+XtT1P5IkC7VaiZDMIEKlX7u3Chk8ggXiQaBfdzxqSNgxFqTo
	gSmpwPAsz0nFgkez1aLVcWQYdSOFER/y/IVPXMX054x7UWaZ/eflXsGDR0mnaRvB4g5ivO3ab/p
	emi4A/Bex5FAJ9j5oIyBVOnQ==
X-Received: by 2002:a05:6a21:6104:b0:3e2:7284:ed2 with SMTP id adf61e73a8af0-4234121c26bmr9181866637.28.1797350861616;
        Tue, 15 Dec 2026 08:07:41 -0800 (PST)
X-Received: by 2002:a05:6a21:6104:b0:3e2:7284:ed2 with SMTP id adf61e73a8af0-4234121c26bmr9181832637.28.1797350861006;
        Tue, 15 Dec 2026 08:07:41 -0800 (PST)
Received: from hu-anupvish-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8454bc9sm2185029a12.20.2026.12.15.08.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:07:40 -0800 (PST)
From: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 21:37:37 +0530
Subject: [PATCH] watchdog: qcom: do not modify the platform resource in
 probe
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
Message-Id: <20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMhlIWsC/yXMQQqDMBBA0avIrA2YaRrQqxSRJk50XKhkoi2Id
 ze2y7f4/wChyCTQFAdE2ll4mTN0WYAf3/NAivtswAqtRv1UzqhPnzq/bt0SglBS5mGdtzUiGQe
 5WyMF/v6er/Zv2dxEPt0jOM8LH696B3UAAAA=
X-Change-ID: 20261215-b4-wdt_cpu_offset-436bc6922e4b
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
        Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: HndPebGwI0tKd2md5gJa6ARJ9e-sAwaa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX/J1Nz/xpeofc
 I5D5SSN/fVJmNRHiqnPLs/doHMb/AOWUtxRnxI+JO1bkc5BA8/5tlL9swSJx/H2vSlUSwuWD7Rm
 qEpvT0Hb6so0RZ+sVhE7+/hTQ2cMiaN+SybV64wdRs43eJs60c5jqDGcfL/s0eBpazOEyP07q3S
 V0GEH5bJcOqOfrAtASjtvQDYU1UApDm5SMqur7M+WmmiBby8sKxqW2VC4Kwp7bLSRQPtn1TSloa
 I/eS66j5rkTupCUMJN2zdCHAI+coK5UGIDVAYY+dchVKz94Yk4PKVQDAG8/ZsF/PyJFAL3Jj9CN
 dAYAZCjumyE5rUgHTsPAnGDgM6pnpXSP533fbcEOTEm1SLebRUt9QIR7b3JFaCIKWt3IHJdwzVt
 YhmCLZt77u/1OqepZg0aD7XeEeYTwA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2165ce cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Nw_vzxhSaeFNrPUVaxgA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: HndPebGwI0tKd2md5gJa6ARJ9e-sAwaa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfXwR5zQJ9ZxOeS
 EXdL1pQZ8gQYOZv1+tr2JckDGhkWjlIO9zh62In6RI9nBF5VR8wFtAqWH32S3ZpxA0eZYN4ehrT
 xy/UbrQ6QYiQpdBJs8VY3vmVa0qYkjo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150064

qcom_wdt_probe() adds the "cpu-offset" property to the start and end of
the platform device's memory resource in place. That resource belongs to
the platform device and outlives any one probe call, so a second probe
starts from the already shifted range and adds the offset again: the nth
probe maps the registers at base + n * cpu-offset, and the driver then
accesses the wrong address.

A device is probed again after an unbind and rebind through sysfs, after
the module is unloaded and loaded again, or if probe fails after the
resource was changed and the device is bound again. The driver is
tristate and does not suppress bind attributes. The SoCs whose device
tree sets cpu-offset and provides the clock the driver needs are
apq8064, ipq8064 and msm8960.

Map a local copy of the resource instead, and leave the platform
resource unchanged. The first probe maps the same range as before.

Fixes: 0dfd582e026a ("watchdog: qcom: use timer devicetree binding")
Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
---
 drivers/watchdog/qcom-wdt.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index f26b66401ec5..c9ad2e135b9e 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -265,6 +265,7 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct qcom_wdt *wdt;
 	struct resource *res;
+	struct resource cpu_res;
 	struct device_node *np = dev->of_node;
 	const struct qcom_wdt_match_data *data;
 	u32 percpu_offset;
@@ -289,10 +290,12 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	if (of_property_read_u32(np, "cpu-offset", &percpu_offset))
 		percpu_offset = 0;
 
-	res->start += percpu_offset;
-	res->end += percpu_offset;
+	/* Do not modify the platform resource: probe can run again */
+	cpu_res = *res;
+	cpu_res.start += percpu_offset;
+	cpu_res.end += percpu_offset;
 
-	wdt->base = devm_ioremap_resource(dev, res);
+	wdt->base = devm_ioremap_resource(dev, &cpu_res);
 	if (IS_ERR(wdt->base))
 		return PTR_ERR(wdt->base);
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-b4-wdt_cpu_offset-436bc6922e4b

Best regards,
--  
Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>

