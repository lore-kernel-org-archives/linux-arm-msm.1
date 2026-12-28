Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481044;
	b=F7bZaukO+p71EWnIAqurhwzdGd6B1IsBUWV9Lp5ZjFn6UukbfF1BFCRI9uclKDxbDag6
	 +ak7P+8Vgwn2GLkYIhtmkCzwVIX6lx0o8IiYTXpqvrOv8QQp6+0PW7tOIZKsZhtpjCNEs
	 udoSREd15O7e09yBJXYmWU8N20PNHOSxraVp5fnF3IhNbPzoKBDFDIaHUhcTma/2tNwoV
	 LlAXRBHiCDHZqZ6aeuGC3b9Cbv3euLSSX8KQo46xXuWXJkuo0oAiDqj0ULLIX4PtRwnv3
	 Y31AX7OWAzT/IWkpv1X1gCAv/VFF0nW18MqsjKAq4z15oVrjE0SQjWRD7ChBacbDkkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
	b=2L+lHhL9x6ismiwOtXTzdnY2WggeuKFJUqUBijD7hk4OxCpEvVlgSuAMIZTwHuHxTG3E
	 uab9IactPOX2GAu0tTxKYZvz/D8r1NbcbGDDJ4KtcGL/xQDMzetiT9fUKsR3Gvy206mUN
	 eamW90t8Lr0VdeckPJZyZGQaAJ9oAarAQh3ZZHn0nV7/9G2pWstZvn7z/NThMB8ny5Ras
	 nzi8JeUw8ELX18j9U61JnJuMyehfQJU7MmQOSRrklVnkNvXf2hKIzgdZzS44h2TdQz2Oz
	 5VAuE3A8SQrA/c56ZslmKNEbtr40WgghIpyh4X3/SqgTHPla3Sc+CwdIsLyw3joyXCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Xs14S/mg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDVVqhYD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530B1606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 18:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530B1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xs14S/mg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDVVqhYD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkHMq1424841
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 18:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wK0Q1/F/hu+KLwGRvjO3vK
	cujFf9bxdH0yoVzWU/Lx8=; b=Xs14S/mgPberXZP2W9A/dhfK4/nrnlYz5gqt+4
	cQZgEjosbiKc3pxgEmz9/N+8x11COQq3uAV7UOvtradNPKRYGorFJHfO5792Ch8E
	NTgwamUCYFa3uBzbfOo+zyxn5o7BKInGPO0d43eY0Z/PbpWkftzY4XSUq4DIG8ng
	g7vBhFxtbLgxu1THZkMV+iEpEWUtDjFWPFgc5QiCYOYmrdA/OUdRGjR9EFyvN/HD
	UwFzO9Lo3+AVdDwtXLQtfLD9CXdU9gtf4gJQbeZYqkJytVzfpIldWajPxj6sMsE6
	JZs9oo4RDdpyVGbz40iuK+UmGXzSNQpqZBlCCxqV/MAut8Hw==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justr8jf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 18:04:03 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86658ca4dadso2283640a34.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798481042; x=1799085842; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
        b=GDVVqhYDiVpL0PwP3+VTDQx7zuj+Y88JxMxpn1wVq4EfP2KSbEN7JJ7+5s4lj/6Gzh
         Re30pVLr1bYjSI4xoHPC2+iWdD3bJ9F0JNK2Acup6qoBdrzU7yn35Z0JwnimspdXtzKZ
         CU0LmG0VwnvyiiEeHzNjBhwEVfOUlR8F6S7bvC7GQspk0BiibQGbRijattrnJYBgMgA8
         TPYXLOUrKSZlinbtbp6XE2L9Ax12Zn3JIQ/QwvwmLd5PPN/4P9tjKc+IcmFW8IlK5cst
         c71eRHXciDhvVqKbYBYPZb06X7T/89wDwhQiCN7hNflDmqKjYBccKb0MMlCUIuLkRK12
         x/qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798481042; x=1799085842;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
        b=2WvtWEZraNc+M7lDsZXEmGWYWUKUqPktYeJv58acUpXtm06di+UcyRkdGOCTmjYOTf
         p8ZtI3nZghA5BqLMDbUWe6PHd7dZw7cH1kSYjr7W0w4NBb1bbkTXoJmqRYDKASCVyPTP
         ZD0CyHuXLMVj+xVZzabT5X+zPcHL0l8XBHLyF2kXOGB4W5kZNKJdvLCxUqSuAsoNQvO/
         LMjch9yUxx/Gi4/q4W2N5lnJEKEdNaLXtfdcmTAq1+srPXRzGtfgC6/GguanCoFcciiM
         CbqxAUnX2i4ApYNVUfcVO234H/86+v8rPAHZe1v08b5uXiCnB/kgpyDblknhybc5zuXI
         ZnNw==
X-Gm-Message-State: AB4q+uFIjTGof3Jf463T7TxbIzjoTH2OZG/MxHjyPgLDf8D7G/NtOmFq
	vPYA1O+l2Kf71hIZ0a2foHJngN7233ZmiE0G2z9LxGW4EImXBL3NLYem4ZcvW4SE6iTQ5VVVkeK
	Rl2IVrxpi7lVb81kgm21gIfLQtU+lQNWXhtGuG9GcUP8XWq76am0BidbytEgv/o6H66Ye0alAup
	xR
X-Gm-Gg: AZFdTZf2Ma9pY1O82aNh/AZWlGSCRuwgrQ0CY5jj++7VgnosmF+EwImMR+fSKbwUnpp
	IotQ7qjjKiwe4mcL1p3RJEC8o8//hzvRAN8aQ/yTOd2GoJsqRfd+Yewf2znZ1ggf8cv+QrGvVMU
	sgIN2KxlPbeRws6y2/YGIgYwqr8mLzB37eYGmkWxLHqEEhkwAszfIanht5EednkMdp4nAFiboSo
	0e6ZIkXg1kiZAwaujVqmXPMyzxXB6elzYokd78S3vFkrFTwEMyQIGLTVm3Ry8PA2lOfOp1VONVh
	oNlg/wuq8IkOyECs/XWn434US7Bz0s/NeAfFSEI9RcTcsR5Oo53L1Gphy69409xpHy6+pX3cRa6
	FCi7ZS1c83CvfRqEGacrL57PEvuxn09JH0bDXQJ6kd0A+/ZkRZRFSjyns6HvY3+VstAohiwXyHZ
	7o/aAe
X-Received: by 2002:a05:6820:c85:b0:71a:e932:8688 with SMTP id 006d021491bc7-73ac5dd3fbfmr14334195eaf.41.1798481042427;
        Mon, 28 Dec 2026 10:04:02 -0800 (PST)
X-Received: by 2002:a05:6820:c85:b0:71a:e932:8688 with SMTP id 006d021491bc7-73ac5dd3fbfmr14334168eaf.41.1798481041844;
        Mon, 28 Dec 2026 10:04:01 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73533a37552sm18005575eaf.0.2026.12.28.10.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:04:01 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 12:03:52 -0600
Subject: [PATCH] dt-bindings: usb: qcom,dwc3: Document legacy extcon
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
Message-Id: <20261228-db820c-extcon-v1-1-6eefed91c2d3@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVhSFOuIhZMB2NR0iIScXfF8
 i3+vyCwFw5QJxd4PiTI4iLyNAGaOjeyEhsNmKHOEY2yvcGMFJ8bLU7pShs7EGJZIMRm9TzI+f2
 a9nfY+5lpeydw3w+C1D1GcQAAAA==
X-Change-ID: 20261228-db820c-extcon-6968dfc22432
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1936;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=+WnGqV2wRexZDA5gtEVNHYNu/G1QkuOrazcl3xwODjU=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrMqSRtQK1u4ML4DUBJ1gThY/oxOuCnQgOYbEUI
 7d4lN10HcSJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCazKkkRUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcXOVhAAnE4l1H/Y1q7cEQfnq7ELzbFOt9IAsuu0bwyA5E7
 UMIGVA+cntwnba6SLXeIF9mGbynzq9dZ/eEgWwOH7q3oa1C8P/QgKcTIT5UijLXp5anchfcwhlj
 qQpnZYkkn+lyokUf4YoNIBqFY00gaAPTIkDmPIf8VSu3zwD+AV0kARQ9auFxmwgSiVoAUPFGTex
 jYd5KtOb4xtxnJ2gFas5bN+Z8k9tWHgbVaR/Wnn89+7iE7F9jaDBMRnZtjnYE8iq70RPl18f0dr
 +dXRhgVXfTEI16fntQHCeTqxBza8jDmUkZrX25zzH64k/JA4xYexcU4S07/LF5aXGeFKAe8son3
 EYfjS236tceWkWemgK/QvPZAn7hHqUQT3ZzUuoy+PJHKqCW45iXq/SfK1Hf/35zus303cnGzLz9
 9VDM9cp57fHUHQOC0jJ8RBvxHvFrciQCi411Qgn6N1BaMX8kdKq39Gq57NYiLNUarC44KLxMS4p
 8MpOnJMt3HuJcurIS6HNIW19QMy+7bTVnlSAStGOy9y3WxliP7Cm3/+JBJvjDSlmdWqou6L7cKJ
 pM+WqDm/3LY2L0tBMe3bO9yxwUdowbl+9rJBDsSLuR19JPlXM/DGKzqXEldw+vsH3nVDxOnkgMh
 Z+NIF/fM0rlIuhVRXmEsJ9AGfn/qx1YlmnbQRhD+m0uo=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX5tEWSNrUOzaW
 LoaF2G7SbkXdvJJHRS9Rp1Zx+zKC3UMoEPDrbTSqNzTWiSMQYqBCNqNykkJqdzpdHfpQxaaiHBP
 VslF9dE/v+tUnYcxORO0khpwx62dZpM=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b32a493 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=0BEgQ9FeCIQ-BEj06JwA:9 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: obT6b9ATVS0ldvs1cr9pbAT26aUvPiGy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX+99ug2RxvB2Q
 8UwgVaSzvOrWkavo7/9EMmRT100iUAF+AsL4vl1k1Y8IQx7a2iQSaggF7kk2F2rVSHHSFWG9KjU
 kQT+HECmOz1XRLfc1KHtozxDIILei5/+5xNpGxtp2h4gihzXdxLaXClC/F0uvlX1WJbvO6BKk7X
 6julg5DflCono1LP+UQlIOtkkdpfRkXgYOie+d7DhmTFCKKhR27zBvDr0Rf/zLTZIK97IcfoEK3
 ZftkqeD2EXoaRKtRVQK+S4Nx1C1g5K4lex04wzkiNbRm5OgIinbm61Cg8vj8ZH3qKblA1u5ndFu
 WHuJNhUddsyN7bjasz1/hHOFUXpD3rkK4A2iupC42zuwoK/e3hT6wo1q74CZXEvcOAlJwGb0elK
 BRve/FmGTHsDDiOveLRfsDLH+PR9ZUU3jeZk0ct1ofks8lwTHeEN1a3qYdHQdmNe96cTwD7xBiU
 rnTc73ENjfW/F0ATLqQ==
X-Proofpoint-GUID: obT6b9ATVS0ldvs1cr9pbAT26aUvPiGy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280070

dt-validate rejects `extcon` in the Qualcomm DWC3 wrapper nodes on a
variety of Qualcomm MSM8996-based boards, including the DragonBoard
820c. The legacy glue driver uses the glue's connector's USB and
USB-HOST cable states to update the QSCRATCH VBUS override, so removing
the phandles or relying on the child's extcon would alter runtime
behavior.

Longer term these nodes should be migrated to "qcom,snps-dwc3", but
backwards compatibility would need to be maintained (at least for some
time). Describe the existing one- or two-phandle property in the legacy
wrapper binding and mark it deprecated.

Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,dwc3.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
index 90daee616880..a9152926891c 100644
--- a/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
@@ -144,6 +144,19 @@ properties:
     minItems: 2
     maxItems: 18
 
+  extcon:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    deprecated: true
+    description:
+      External connectors supplying cable states for the wrapper's VBUS
+      override. If only one phandle is specified, it supplies both states.
+    minItems: 1
+    items:
+      - description: Extcon device supplying USB (peripheral) cable events
+        maxItems: 1
+      - description: Extcon device supplying USB-HOST cable events
+        maxItems: 1
+
   qcom,select-utmi-as-pipe-clk:
     description:
       If present, disable USB3 pipe_clk requirement.

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261228-db820c-extcon-6968dfc22432

Best regards,
--  
Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

