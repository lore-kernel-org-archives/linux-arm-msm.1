Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118797;
	b=Vr8e/CVTjaDL/fn4TGCQsY6tThiRg1E7GtgR8JwFZe/gOAKki5wmZYjbtTHRd2cfrE9U
	 pmda6cpfROpbJi4kbFwAhd5v+2I0FWDlHqKAnTxMuZ9kf3A7FC59YegiB4BZNdSoErJGo
	 vJL9dsMczIkswGPvwW17oqEe1CEkqIprOyJOHZebpzaY2fTYk3dZgRi/t7Nyourekn/6A
	 QxXYJnNnRm8QTk2lwm8pNoa+Ij7YvsUyXxjHbHLp8W5GuW/R9XTMuxwXqq397GtZEDk4X
	 jk6rPoxOcsG+uyX913xTJwy7Rw4VNb6fnGS1rBc92SSYf9V7c97u+gYMhMFNzy2ebDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
	b=WrcIiHu51njUBjoH2Fqx3ksnf5Pyixeti8P7Nx4/ZL9VSsOv4niXFl7rrSpxwgWj3tmQ
	 yWI004RLLI3lAUqhii5gpHnhqw8x1zGM4qeBp1NE3bN0GiklAs7twpc37e8Hy1GHE3aEp
	 jlLIogWm/50TgmdS9nMYUuVHarfwem3Ml2B89ko69Tf98sYkssO6lniayq9KshBAd8oQe
	 QJwz8g5ydgPL9gUqYfYviRtH9Tj4+WvRMzp2OA4fiKqss/PBE8h54m+xLRCyc4ATZa6ot
	 R5AkbRhJ/PlCnU6wBwoMC96TOF9tb1MgXoL3N/0FybPu4r0/Qd0JMVz3NQUPq1Dii0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+p5PvG7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cr+Tm1DY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEFF606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEFF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+p5PvG7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cr+Tm1DY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3m6B1749624
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=; b=T+p5PvG74yfZQgVo
	pU5nYsl9I4LcakLWKnlEi47AjtBZA3O3Kwl2AT3Zm0LFlkADXXD5FAP4IWtlCL3z
	13yWnJbicjSzZOVZNOuSiEWgzSh2rCDY9M6a+/913wv04DSntGXKI8nz5paFUYXz
	fPlcqI6XWEZB4X8yAZPnV6efz0n8EzWFkKKexDls4erjGfFch8iJg2rt8YnoEzEF
	WWdDnwjJrpmI/1vsEhlEetxlflJMiFAlcpaXWa0rJPSXBSZEFnMhcKLqwZig9QQA
	k6CdO2uyfsfsg+Ycq2Of1QvneH581AmS0ZFdeTUIEs9B0+pyY8FOvAzayranhIvC
	civ69g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnkrnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:35 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13c91257dso2179298a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118795; x=1798723595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
        b=cr+Tm1DY2OA8qO5YDty1gmeYLynP2gn/C7iAK7Vlt2eh+sRuNvkI9MekmAUU/nuD3i
         vrq8GRKdwkwL3qZzwwjDXOJZmPo2F5PLvVYTKkU1YKmbzvEwco4DXfnpldSAgTkl0rpe
         xL9I/hjr7HRRGTpSc+g/8PNjtCsGHfK0Zz7DL96typVH5t1YMohd4jBMComFLMRH5xmS
         aktN5Q6zkGRC9MSFrg87LQZ52uW40KIrYdOFb0iGqerY3hQa5rBL+GBR0JtdQpuboCmz
         x5CXhNsAUIOB0BYOqposctOV+P/2IJVcQKUhvIuTQVpYCjdY26RfenHRGxlZJswQ/+PP
         QaIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118795; x=1798723595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
        b=J1jcpJgYahgoh1LCJjRvBy4f1MQpwtsAM8sb6D6Z7Kxv9AC7197e7wRIcd2mQ1AF0V
         CpA7B5/wWDOMwn6xdToUBtHfly8LsCdD15sb7ovWpijgcsGNGyNz8719LxMKjqAZXgml
         gjRoJm1WxOzvttj9F/meUUhXhU02+PvXxCr1UwVtXmIkW0yoX9nhQION2XdkUGlS0qSJ
         g5syMlbeaMihcHXtcyToBH6mrmQcp7wmJckyBD20L7II6lVwG3/EYAs2h80YLiRpaKO2
         1of7z7G83ThIfPg68k3pp0USI+AM66KF4+iy/dz3DuNsQ7e5hxLPGjvK6hCVLgApF7+c
         NPjw==
X-Gm-Message-State: AB4q+uGESesC2D3ev1dVHDZKPlHcsPPJIoOLUFiTOZNMdNCOomfq+/Lp
	XG8Ov7NmLcJowhhYMDrE11smR7U4XVFpLWfzlTj+Ch1IyIbe6YX0HLvkF+Iqz8xBZNx7QjOlVzB
	aOoPSPzsdRBCW2cEj6gftuvC/O0PTOwU557OwLTFFTYqm+yBcjuJHvdu7FCvi0MS25A32
X-Gm-Gg: AZFdTZcLaGIBiYyx67AcDLVys4noaK/kPptP/xly9jLX07a12DuuKN7/IfeDcyQxXxN
	KvilYS395t9l7XvBnJKCV+vpSFMnmUvyg5cos6qPn80r7SZqQ5/khO6SHfWSlEEsYnCari1sicL
	cpJaiiSvQHGXJqNmhd1ABYbI6iOnOjKrD+YcdgpOlmGKnFzR56v2xMb2TkjlseInQviMd1Ajiaj
	DxHM6/TvB5vnppNO0J6Ls/Y7fuSlxmcqziPqiQN5j3Zm04BH8Z7yp4akWCpiTy2CwN1GGGRVPUL
	I8U7RgClv6TJhLQrbkws16mLGjkAlvYDFqJAOczFjJGFWb2auWY89FWrd4BQohNgU/mPg/x2PX1
	2myjXHBzWOIBvPT6CVdwGiFsHqtndoMqRreG6YEr8ZxVwY6swPBpDA2Rgm/Lss+OjVIWlrAHJ/B
	GDaQ1BLthbCpz4+J957jUiyjPgqBlh9GdaoyagQJOREMtvNnWOIQMG+YIRnkFyWnTlfXyPHf17x
	sEvONK7hQ==
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr7197030a91.8.1798118794969;
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr7196999a91.8.1798118794284;
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:52 +0530
Subject: [PATCH RFC 2/4] dt-bindings: mailbox: qcom-cpucp: add channel and
 region encoding macro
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
Message-Id: <20261224-mbox-v1-2-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=1314;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=lS1p6aHLEfHk28p9d/ol5vjYw6CNpIKHC/+O4tDpiFs=;
 b=Ex1ff+vKAQdGp+bhV7svNjkiGvRvKsfKb9yQ5RXF6N+rklgjraqi/0zhNa6W4hly//JZDyDcJ
 1zukVqYwgD2BvQllMnuJc78bmuDsCRU6v4LbVlDUu6Pzfw3FORLTQaV
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-GUID: dkHr3ZsjLrQh74CXKhsZipYTzZNwaroQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX769D781vbnSk
 ROKMSQGtJeUQHz+SWnhybS5W/bkjEbt9fWzZlbdSSSau1wm/UuPjowdgTusKVtwR5fZUbU2akEw
 +EJ37z9X8t+UPasuKfGiZj4KeN4udHHnCQ5b5XvMCMsFS3SQHrRqQr2zqiPPY3mk7UAZL41RoVH
 p9egDcc/n8maKiF7AE8ISt3q9iwV5CTckZ97SXmoX1fy1IyScfagY8gz+3mOSIX/0ZFQ+3E8+sy
 ryeYeyFro8oDduhPEaBbC+g6eDjUx7TiqoAONF4mMARW6UvSXevtIytANkN/Fv/ZDLeYP9YYSvk
 B9RXfSM2V8JZjUzLghckOaUGSS3/4KshgR5jtJoBDZb+wxBEVMbir+bav55eEg5lBKdOfx+LgNH
 9kyhK1ewgO1NxVPCi4ox68G8wc5eKGS34eudnwOeMqI9229g1O7uV1dOOixUWWNZBWgCshM2KaC
 qc+HwbYJsE06EW7n5RQ==
X-Proofpoint-ORIG-GUID: dkHr3ZsjLrQh74CXKhsZipYTzZNwaroQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX1ZdTI5R9ytsW
 /ltxrR8uj1V3dQbr23rVMUdzeOhHKNSOFHWpvU3hUxe9zomsl1T9nEHAdO7qMnv/JIlkJYak1V/
 3v3U1huJgkSt+NIFb93+PzNUcvOifqo=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2d1d8b cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=p_bnyQuBQKFXe1mSOP0A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240053

Added macro to help encode desired channel and region.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 MAINTAINERS                              |  1 +
 include/dt-bindings/mailbox/qcom-cpucp.h | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 46c416cadacd..d4e8fad2668f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23117,6 +23117,7 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
 F:	drivers/mailbox/qcom-cpucp-mbox.c
+F:	include/dt-bindings/mailbox/qcom-cpucp.h
 
 QUALCOMM CPUFREQ DRIVER MSM8996/APQ8096
 M:	Ilia Lin <ilia.lin@kernel.org>
diff --git a/include/dt-bindings/mailbox/qcom-cpucp.h b/include/dt-bindings/mailbox/qcom-cpucp.h
new file mode 100644
index 000000000000..8961d9e3ff9e
--- /dev/null
+++ b/include/dt-bindings/mailbox/qcom-cpucp.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+
+#ifndef __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
+#define __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
+
+#define QCOM_CPUCP_MBOX_CHAN_MASK		0xff
+#define QCOM_CPUCP_MBOX_REGION_SHIFT		8
+#define QCOM_CPUCP_MBOX_CHAN(region, channel) \
+	(((region) << QCOM_CPUCP_MBOX_REGION_SHIFT) | (channel))
+
+#endif

-- 
2.43.0

