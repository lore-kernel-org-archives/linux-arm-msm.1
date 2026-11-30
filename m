Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060498;
	b=cszI/NPCxo1n6kkw+6u5bJeeHsGeHZkmdARarQ05DNAnAEDWhJ4WeDh1WyY9DBZZTdXI
	 R1b/lQqLGiauNhZET7eNcdNX6VQQ/WEg1xfNT5SafMnSiUqDnpBNOyzTxoC4TUzlMgYyQ
	 9EHPRCpb5TcolRdCHwwW7dVvp2viciafj63lzvI89qLhByClHsZ6jRxz9u5XthQrvRdBy
	 1giorS8uEyAmh1TaFgLa8uPSo/uX5Bw/lwGhH07w6Cx/oZqJUBfUF/YvYn8OdRTQqkanZ
	 2WajthkHyKl0BkRu8jM/zKQP5orcMKsPBBgAI7hfnJ7nmhk74sfn4NRnvwLsGGKk2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VmfdtYZVkQo1vy7OjUNJCXoR9KPx1MgN1bXEEVj2OBM=;
	b=vrElerMK2IkYAsKnlIjGgFooMdQtIHOSIehT/a1AX408bQV0b0qbO2C0wO4I7y3JwAgy
	 lZdY+sY9/bv8+nrIC8ap3ZSktCDPHTRgxUmNfXjCt6hoY215fLsj6S0THrf/laHsqOu+t
	 Y4PdYk02xCaPw9HYURbYIRwGIz/AxtvbrtEKYjRVMciT9CL5hjvVtdJWOo4qBLFoCiBte
	 64/OBaQmilW0phsjXZ35oaSfF4a7Yp5P/c9I1qdLESrDR9qqCb2r4v0q2D7Zok4AboVZ1
	 zdXHJTAtYgx3Y+avXoo5/6gyx/d5jO1ttuhuPA4AYso+ueFIuJFZcdYcqyaZYmAo3lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pevcoRCm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Mi/4Gcdd";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBBF606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBBF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pevcoRCm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mi/4Gcdd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrQd4051597
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VmfdtYZVkQo1vy7OjUNJCXoR9KPx1MgN1bXEEVj2OBM=; b=pevcoRCm/oaD26ZI
	8ZlHKI42RBTSAC2L4mpqCgCzeZmUXjH3oSg17dA71F5Y2sJ483z5uJWxwHQixC1D
	iaLoFoduEorwSNBIC3FeCw+K+bAcnAXwoBj5pTC7jZzwGsorfM57rOTdZ3LyUa74
	lVUasIf9vpDdUs9onjTRQK4Pf50u/fjjdty5NloXZOvjD0ThTaZq3rxn/Aj+xssR
	1TpETgl4SqYCL9ivXHfOSwn8y6pYBCzqwuobMsp5JPWvlnjScEJhJ6Dt2xZWHrKE
	L6HNPTtalhDV7rhVzExxbaw+NMdJvXMCuFrUzmPPb8CBe3uV4+0cRZ28oYg9vgw0
	0PGNEg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyhkkc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:41:36 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3854627c1c8so13913254eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796060496; x=1796665296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmfdtYZVkQo1vy7OjUNJCXoR9KPx1MgN1bXEEVj2OBM=;
        b=Mi/4GcddLpwB3zCgsVFoo3iSNAlNj3PIyXOL3VYoKlAM0V6DCaJebqeau00NbYi/5x
         oC3bdxo9NQLOGcrkdf8DWbGqKmbdnWwaJ5ewEP6kOSqSzrUbkOF6s55vzwHV//EZG7mr
         mJc5IuTS3dhw+DUhpOv1CV58p2ZnEfuRjQsp/VriQFEDGXYW5ZFtxUt7Gru6XoN9E+ha
         ZCDMPFgAAcsUNLG8de4i8rXelLwSy3VkWaeFuMb0M3wz+t9KaHpJRZpgngykLJVtlEIf
         zsOcKcIOVqdK7bpW8RacWNk5u3bb7Wl3ZnYagCIjZQWHh4dl1YGL6tne9hcsVxPMCK1k
         KBpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060496; x=1796665296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmfdtYZVkQo1vy7OjUNJCXoR9KPx1MgN1bXEEVj2OBM=;
        b=AD4I6//EOB8MWOstSFd8LGL0W5qbG9Ik3DN2XszyXJVfr6I6MtQiXIDZqQcTcEdMYM
         2dxt6bUItmEZMCy329d6CoWLm2kOKHbGE97KKuesb5RwoPBE/Fqvf4Eg5m2+flQxd3GK
         j3ElHCB+cX/jG9U3Bd/k/iLgOupPN9g0Si0ZpDkVdN7B99+FVYwqr/U6CjaJ8UF5SrNo
         7nX80MHfCZBf7CD54et4BTpnorK2LZonMO+0BLB0Dx4qocLQx6H2SioWqg4wJ8Gp50MS
         1N/vLbDiJ/4huBmDF59m3S62ogISz1o4OywP8I9535+gwjHYSNpAkA/yRKhLDc7BBT/M
         g+MQ==
X-Forwarded-Encrypted: i=1; AL+hErHURR+B+5juqcDMuhIF9Piv20GgG2FDYwLXsUCOjrDrkrf3ck8Me5oT/CnWVfSn+sbqPzUdT+3YOORvJgbE@vger.kernel.org
X-Gm-Message-State: APuU4Z/dhHEwvTN7GFtxVjfMc5blplghng/eQOm3KrW9HxRnMfiSteQO
	IvRkwjssV8YXPaWviCJBchTPBYqx3QVD3lYMS3S7TdUvw0dAxBvJphFHLXty8c1vSUL9BBrmR0C
	9r4K+WrJXRiTkTosqGM+ihX/vo1ZIfZUFAg/RuswITO9Kqm1xamX4pAQzIldJBbPz6PDS
X-Gm-Gg: AZFdTZej3V9bv/MHq6f4otMuOiNJiij2XlTjZJ9bVmoMfb3K5f4BSteRCvKbkkx8UDc
	K5rmF8WHw1yesWmhX7/+CvzdTKZhYFUJ819nSl1Y3te4JLALV3CBQXgRU+pi2DpiKZ8FrqeA5IT
	n7T7aQC/3v72CqyWj2+gkBwMwZPJny4WqXI9xP7v9A312pVQgRl6JNd9FI6heaWrbgRTAuKTEac
	kYEoHQUKeqfaE+93teI5FJCbVp2/FPAsDG58/k8Sv7Ll13VIPZZv6Cp8DDZgYaEtkwpb3ffPKr1
	NlqrMEl/L5wr21HUnJBp4ivgwOQ92XPppz+agp4kk0JYGBMGSGqaWE+bhtFL489nBDJVoiQaGC8
	ivTTP5Ab2H0oPehtVxLtTpE9UvpNyIL7gMI7/uhZlJeGdWaMkjnCCvCLoFH42um2ozpBOYql99K
	4jJA+D9ao7PujjLp1sylm/CbDSwVwmE5fz4hVh3j2DaQY=
X-Received: by 2002:a05:7301:909:b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-386a3fe48d9mr29800722eec.4.1796060496137;
        Mon, 30 Nov 2026 09:41:36 -0800 (PST)
X-Received: by 2002:a05:7301:909:b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-386a3fe48d9mr29800695eec.4.1796060495596;
        Mon, 30 Nov 2026 09:41:35 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm124156668eec.10.2026.11.30.09.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:35 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 23:11:13 +0530
Subject: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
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
Message-Id: <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
In-Reply-To: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060483; l=5084;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=+ZLIzWqr3mrI5H8/1DelxQFkUcdhbhTex9DV2fHySn8=;
 b=q9/JaYSw2QEewZv10h9Q5jum9O92lCRvUBWmjx0Uav8FhPwCxz5yFlaKWqfJyY554rvArGFcf
 /rphqLPMHYMAtQDJZRkbjzaXZ9Ivj7RvD8WYrxOPjqCYt2mBnz4oiVN
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfXx5TQ/2S6tu5x
 G6bBJKQl26GheeISkfV+Drlw2McACwCEWJNIuJ7EnN+p0yJ0Iw2mEdIgeGJ+r8M83KBsM/nJ1rn
 cfa1e3UI3Wwj+SN5Xl1x9PM20rnab5VCY3iGh/hYD0B5vjX9GUAHKkFahxDdntrhGiceyxMRXMm
 upfJ7Bz/bbxQ6aQ/oot04KwmeCwQPRvTgkUzmoMGwdVMmSVxDkve6rvoPPqlO/EVPX2Y04Qxzbb
 XckiACrdrSN2A6qce9vjOgMyv8JlqDhMeFY25Xy4xe269n8A8FfvsmhDUDSHl/NLNBOtol1nRwF
 3hNoCMzMOz3+it7c0/If6pvOZGyXUWc59Ngi3ye9IIRFMJzGh9fTRvz1u5sEjCKLRLBSofS2MZO
 2sPfRkY4Pq0+nzehcKw5pB/A+KmRu8+3KyKmft/y4eiSFS+t5f3qPlDqo1/Un7X6bP3osaPxOSZ
 siLLCnkqta3ZZvZPjgQ==
X-Proofpoint-ORIG-GUID: FdOM6hT20QavGSkaay-ScjzlVWoDTXcg
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0db551 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=jhdR3lXfd8M1jgZkkRsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX+6Vgii04oJZd
 /ixssQFdl0KlUOPI369WqDizBYZfkXrPXSD0WrqwGpSM84RbzS/J/kPQvdUPc9/oVNTDB9a4PZK
 OkF7EeLJ+6SLEOjC1qMuWnfDojIGCJk=
X-Proofpoint-GUID: FdOM6hT20QavGSkaay-ScjzlVWoDTXcg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

In host mode the actual transfer speed is not known at probe time. The
DDR interconnect bandwidth has historically been voted at the maximum
(SuperSpeed) value unconditionally, wasting power when only a
Full/High-Speed device is attached.

Add a USB notifier that fires on USB_DEVICE_ADD / USB_DEVICE_REMOVE for
devices directly attached to the DWC3 root hub.  On addition, inspect
all USB 3.x root-hub ports via xhci_portsc_readl(). If at least one
SuperSpeed connection is active, vote SS bandwidth, otherwise vote HS
bandwidth. On removal, drop the vote back to the idle/unknown level.

The notifier is registered when the role transitions to host (or already
is host at probe) and unregistered when the role leaves host or the
device is removed.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 88 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 87 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 52ec7a0709ef..fdec21b30420 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -21,6 +21,9 @@
 #include <linux/usb.h>
 #include "core.h"
 #include "glue.h"
+#include "../host/xhci.h"
+#include "../host/xhci-port.h"
+#include "../host/xhci-caps.h"
 
 /* USB QSCRATCH Hardware registers */
 #define QSCRATCH_HS_PHY_CTRL			0x10
@@ -86,6 +89,7 @@ struct dwc3_qcom {
 
 	enum usb_role		current_role;
 	bool			has_eusb2_phy;
+	struct notifier_block	host_nb;
 };
 
 #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
@@ -597,6 +601,74 @@ static int dwc3_qcom_setup_irq(struct dwc3_qcom *qcom, struct platform_device *p
 	return 0;
 }
 
+static bool dwc3_qcom_is_ss_rhport_connected(struct dwc3_qcom *qcom)
+{
+	struct dwc3 *dwc = &qcom->dwc;
+	struct xhci_hcd *xhci;
+	struct usb_hcd *hcd;
+	unsigned int i;
+	u32 portsc;
+
+	if (!dwc->xhci)
+		return false;
+
+	hcd = platform_get_drvdata(dwc->xhci);
+	xhci = hcd_to_xhci(hcd);
+
+	for (i = 0; i < xhci->usb3_rhub.num_ports; i++) {
+		portsc = xhci_portsc_readl(xhci->usb3_rhub.ports[i]);
+		if ((portsc & PORT_CONNECT) && DEV_SUPERSPEED_ANY(portsc))
+			return true;
+	}
+
+	return false;
+}
+
+static int dwc3_qcom_host_notifier(struct notifier_block *nb,
+				   unsigned long event, void *ptr)
+{
+	struct dwc3_qcom *qcom = container_of(nb, struct dwc3_qcom, host_nb);
+	struct dwc3 *dwc = &qcom->dwc;
+	struct usb_device *udev = ptr;
+	struct usb_bus *ubus = ptr;
+
+	if (!dwc || !dwc->xhci)
+		return NOTIFY_DONE;
+
+	if (event == USB_DEVICE_ADD || event == USB_DEVICE_REMOVE)
+		ubus = udev->bus;
+
+	if (strcmp(dev_name(ubus->sysdev), dev_name(dwc->sysdev)) != 0)
+		return NOTIFY_DONE;
+
+	if (event != USB_DEVICE_ADD && event != USB_DEVICE_REMOVE)
+		return NOTIFY_DONE;
+
+	/*
+	 * For direct-attach devices, new udev is direct child of root hub
+	 * i.e. dwc -> xhci -> root_hub -> udev
+	 * root_hub's udev->parent==NULL, so traverse struct device hierarchy
+	 */
+	if (udev->parent && !udev->parent->parent &&
+			udev->dev.parent->parent == &dwc->xhci->dev) {
+		if (event == USB_DEVICE_ADD) {
+			if (!dwc3_qcom_is_ss_rhport_connected(qcom)) {
+				dwc3_qcom_interconnect_set_ddr_bw(qcom,
+							USB_SPEED_HIGH);
+
+			} else {
+				dwc3_qcom_interconnect_set_ddr_bw(qcom,
+							USB_SPEED_SUPER);
+			}
+		} else {
+			dwc3_qcom_interconnect_set_ddr_bw(qcom,
+						USB_SPEED_UNKNOWN);
+		}
+	}
+
+	return NOTIFY_DONE;
+}
+
 static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_role)
 {
 	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
@@ -617,6 +689,13 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
 	pm_runtime_mark_last_busy(qcom->dev);
 	pm_runtime_put_sync(qcom->dev);
 
+	if (next_role == USB_ROLE_HOST) {
+		qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
+		usb_register_notify(&qcom->host_nb);
+	} else if (qcom->current_role == USB_ROLE_HOST) {
+		usb_unregister_notify(&qcom->host_nb);
+	}
+
 	/*
 	 * Current role changes via usb_role_switch_set_role callback protected
 	 * internally by mutex lock.
@@ -749,8 +828,12 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
-	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
+	if (qcom->current_role == USB_ROLE_HOST) {
+		qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
+		usb_register_notify(&qcom->host_nb);
+	}
 
+	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 	qcom->dwc.dev = dev;
 	probe_data.dwc = &qcom->dwc;
 	probe_data.res = &res;
@@ -789,6 +872,9 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
 	if (pm_runtime_resume_and_get(qcom->dev) < 0)
 		return;
 
+	if (qcom->current_role == USB_ROLE_HOST)
+		usb_unregister_notify(&qcom->host_nb);
+
 	dwc3_core_remove(&qcom->dwc);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 	dwc3_qcom_interconnect_exit(qcom);

-- 
2.34.1

