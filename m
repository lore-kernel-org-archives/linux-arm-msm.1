Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646590;
	b=wPgBzPIxq0nhLnrZfF0CAFgj4KY5BPzRfua5QmWOWc5lr0D8LTcZENID7QqfGHGTeAv6
	 xDCk/fMqiDK3XAA19zSb0QB3gsREryGkxbsKuvXMyzrDaWdsn9Gvlgn4+XQRgoUwDNede
	 wncA3Ht3JUAP28OiiPoHKhn6jwCJuey6EsMeFZkT/nSCvAFhlcp/e6bhFZdOzBtLOv9nZ
	 t8O6M4d9RlYMeJWEf/b5/JGzqy+9oORYqVU10osDHM1mFHLlrxybr0nRbXbr4zoof/xTM
	 taROkX5FR16p7hYXuCl9xG4IQuqUaLA/HfDnSkTgMKKyVMGglI553m641Tyyx5oFN4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
	b=ZwLcSY0J+o9G9dCGC0yV5/jpmhBdw6W5KX2Akr3YV1bc2q4W01pssmRHJsR5Sr5pL4BE
	 DvwCF5YSd7jzjJwhnn2nVJIxM+klsrTsvihYiXwMM/gl0j3iUe32u7OxIBVDqjfLrJij2
	 204QpNw1oELRr2Ec+hOBdZH4+Rq2iVe28hmgyHSQIB0+7u4V3dukIA2qIvUNvQosCUxjD
	 euggvUCPxWWTEYuO0jFJRPQ85Fi4W0/htl90uj8DscXWEnNjuDIe918S90vSVke/THB1/
	 k0I9FloprSUomLVltFMkUyWkHumzcLScnav+sjRldJEzdyrqHYq0VnmRPjGJc5O/UjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jALOkfdl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49066606A32E
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49066606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jALOkfdl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRM6R863469
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=; b=oiJmfIQcirN/7/Qv
	PRcf38wQp0EfTEZA2r+Z5AT27aU9Ez46rauBTGJI9eMZ2MkRkfoFRqrtqvIaECD2
	+r5GcFbs1LgKBhaU+Pw1/FPSK4RNwRxwmpKoAuISdwbvkguTm5ANQx0bvfPliPVo
	L7jGdxYq3Qk0lCemOSdUKFEwcZQQB1AWbbQNqrEGx157j2uVK6tHf+YHwzG1hxlE
	hc4wX59v/IyznoeBcvTnntiAxZVUXUkmYxN7FBm+RsIZB5BO9IEyKqGeA5K5XWt3
	nKm1WVanby3PhEcqDMOskPZIFRyHr1kwOBXWnWOUK4TP87p+xaebwsi03LnU7mNK
	+Rkxag==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc6w7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:27 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13c91257dso1753811a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646587; x=1798251387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=jALOkfdlPPhQ0e+MUy30yT4GB/9JNYsfBzAp4MUWQr966fSls9Y4jQl1kLYzeWz7SI
         Uy2ygerSqbqDgAtzw4btzqVwW27DpxIsPG4tgxeTJCFFQIm77H6PAuBYT8OHjm/ly+Dq
         s+Cy9gHwP1yGFEHavjxMSBT+hck+eA2KLLbNQ1EjBLV+bvzw2im34GbviTKt4WT+WAZk
         orStl7XKjFFlhuhPA01GrZNS57JfsLviuptZZQoPX901fkc8/StzcoL297QwiZPqKjUI
         C2LpHxmFwj4j9sKne5DlIer9UR+R5E25ukg8rdqQo/FmMOtn+m7+gBH3sBTt/zljQpX7
         J5Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646587; x=1798251387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=VbPYnz67kIMfpqsFND1TK4hbXL7o6U4zLjsu/o5yqcLNfXEjWM8wXjuESdUz9rPzT5
         ngq7pWTbsboaLUMIRB0hlOEw1m8Bax1Vn8plLH+V8wIbxnPbYckHvct93EuP8AyObnMi
         kbubL86aQn5Ac2V7C61VEwsSrz5qcwRSO9BbeRoU5QhevQ5OI1U267W3vY0Uno+3wdeG
         NifD9eJ6KDl/Q+cbtF6/8lQukDJvalgfYZ/PETrY/iDBZVYXy0T0hHT8S2fZLOmY1D3+
         Omrw11sFFirmeH/9TrJhIpjpyiiCZvRH+l9fLGKqygur22Ftjs0abs+DnsdpzlnBFHk/
         3P3Q==
X-Forwarded-Encrypted: i=1; AL+hErFWUVpVBDBv25OSo9E2YeUc4AGSsO2MyYZYAC6nEJ3+JCpdh5qcZI5ydwp4N7OFOwuKMdPr3k7njYd3T3hd@vger.kernel.org
X-Gm-Message-State: AB4q+uHksJ6h+d929hwwU4VYVYEWiRk+AVgYqWY8fD5P5l4zo93Yy6le
	L4UOqfBnMdd9tgE/FPWqtneWaTmywIaIhfBw/RXEdNFb4LgcoqBUXdFtVF3KUZUwkn7AxvAT2GC
	C3u8xYcc98g1pEeDXB7lu3Aj3KhDcul5CulwLCk3c62rvZTeES/lDZNNAwfN9rFxkHr9k
X-Gm-Gg: AZFdTZcVqfE2cPoRFZkFsMNar5aVp9BezyxN+s3SqyBal08XCCquVRZtKPVzKpFRwSO
	MYKBHdQLHlsnglNB+vW2xqys2/EPrJ05aX9SyGa8Oe1wWJymsTgkHPifJ1pQXL9HoXjTticX52X
	eUO7UPXb86XaLSZSi+ScLCe1/8bJ+oefMxj3TpLQsKa9JqaazgZtWviFRl+v5JKfLMnMiqhNApY
	ILuovJG9fOWOqTjWO6wqlcTakldak2TN+KKvUmqQsvgBvTe1mP8dljZoLfQsMI4XYbx37uzs879
	c4KCjte15898ewy0wqAAcVYN2MktO3sBqiBHvihT3b1b3Uuj04S2hXCCigjG2AHAGrBLLtU3fC7
	KDZ2iJ5uLx3AnDlZLGp09xCiRTPBebrZ7z7SJpayv1Xook+5qwMNHHCx2YL8zwbrNuwGN0Ph5O9
	ESl9SDzCLbAVJjJxZnXFI=
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746645ad.34.1797646586689;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746445ad.34.1797646586177;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:25 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:57 +0530
Subject: [PATCH v7 1/8] PCI/bwctrl: Set host bridge OPP around link
 retraining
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
Message-Id: <20261219-bwscale-v7-1-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=4115;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=n/co0BdSPMyk04HJHcrcEygQbaWj9Bss+uLstRUZ7h0=;
 b=Y4GueaumNvDmKZeEZWUM9d91HHnzH8mvuLUuLxsAJsCta7rDWtpKgm89wVCbVjnEFMxsD0oNP
 GSufIAleOfWCLZpEDe9D8NSll9HHDWIKDZ0majrb6Bblh9MP48sX9k0
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: VXQo9kCiJ-2Tf3UizpoQAyjKdStjQEl1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX9V9SeqVLKSXD
 k8ZXoDdt4+gZYaMZPwrVdfuRvL9thbycl+m1zbSCLH/5w5U5LivBiutGtICLUSxdxDV2Un3We4v
 R7oaD2X/sEmoLtNbmiMlV5jqd6wI1K0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXwGQrmckuLGeQ
 DM1lvzDEnVpXXeqNyNaiAIy2MCwzeifwHBpHokrH401RsOlfzfqJbpMemufwt/vIOvUEHK6+5Bv
 BWuNkzVjgiNQSGY8PEkt7QcD+L4cGQ9HpMOgxB7j/OyVVbQcYv7jm8F6X7uw1bOwdfELa2YzTdq
 LdnOglI9SuDZ+jMDj3gxHcaHnquXWNfwHt0sUFBdNynK9a2S1TYlvf70RTJPuy0S8+TAbb42KcK
 R4hnGZy5hcIPSBsOKmcuj327QxlH1GXBjlKl1RGiTvSIiuCpV+q3/60T6v9p1b03G1Ixns/TIDk
 YbjObfrlT7cACN8yVnTp8AmH2ZHy/ahx1KNMRGs6z6dYkHi34FbQF2DocbUBD0AH294nId70GEt
 NJaqjZkFB5rloWgZdiBc5+Rg8qGFZ+aYVxtPNZI7bwB0ctX1+M6ArjloruKhi4pwDvalL0kOInH
 UCIRYCxFFA0mr1otC6Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25e8fb cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hUa5GYndBBsDDOPyP6wA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: VXQo9kCiJ-2Tf3UizpoQAyjKdStjQEl1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190008

PCIe host bridge devices may need their operating point raised before
retraining to a higher link speed so that hardware resources (e.g., RPMh
votes on Qualcomm platforms) are available at the requested data rate.
After retraining, the operating point must be updated to reflect the
actual negotiated speed.

Add pcie_set_opp() to look up an OPP on the host bridge parent device
using a key of (total link rate in kHz, LNKCTL2 Target Link Speed
level). The total link rate is the per-lane rate multiplied by the
link width, so that OPP tables can carry separate entries per generation
and width, e.g. Gen 3 x1 and Gen 3 x2.

In pcie_set_target_speed(), call pcie_set_opp() before retraining only
when upscaling (speed_req > cur_bus_speed), since only raising the
operating point requires pre-staging hardware.  After retraining, call
pcie_set_opp() unconditionally with the actual cur_bus_speed to settle
the votes.  Both calls are skipped for downstream ports of PCIe switches,
as those are outside the host controller's scope.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # x1e80100-dell-latitude-7455
---
 drivers/pci/pcie/bwctrl.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index 3b1122461ffd..1c52559244dd 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -28,9 +28,11 @@
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci-bwctrl.h>
+#include <linux/pm_opp.h>
 #include <linux/rwsem.h>
 #include <linux/slab.h>
 #include <linux/types.h>
+#include <linux/units.h>
 
 #include "../pci.h"
 #include "portdrv.h"
@@ -98,6 +100,37 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 	return pcie_retrain_link(port, use_lt);
 }
 
+static int pcie_set_opp(struct pci_dev *pdev, struct pci_host_bridge *host,
+			enum pci_bus_speed speed)
+{
+	struct device *dev = host->dev.parent;
+	struct dev_pm_opp_key key = {};
+	int ret, freq_mbps, width;
+	unsigned long freq_kbps;
+	struct dev_pm_opp *opp;
+	u16 lnksta;
+
+	pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
+	width = FIELD_GET(PCI_EXP_LNKSTA_NLW, lnksta);
+
+	freq_mbps = pcie_dev_speed_mbps(speed);
+	if (freq_mbps < 0)
+		return -EINVAL;
+
+	freq_kbps = freq_mbps * KILO * width;
+	key.freq = freq_kbps;
+	key.level = pci_bus_speed2lnkctl2(speed);
+	opp = dev_pm_opp_find_key_exact(dev, &key, true);
+	if (!IS_ERR(opp)) {
+		ret = dev_pm_opp_set_opp(dev, opp);
+		if (ret)
+			dev_err(dev, "Failed to set OPP for freq (%lu): %d\n",
+				freq_kbps, ret);
+		dev_pm_opp_put(opp);
+	}
+	return 0;
+}
+
 /**
  * pcie_set_target_speed - Set downstream Link Speed for PCIe Port
  * @port:	PCIe Port
@@ -118,6 +151,8 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 			  bool use_lt)
 {
+	struct pci_host_bridge *host = pci_find_host_bridge(port->bus);
+	bool is_rootbus = pci_is_root_bus(port->bus);
 	struct pci_bus *bus = port->subordinate;
 	u16 target_speed;
 	int ret;
@@ -130,6 +165,13 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	target_speed = pcie_bwctrl_select_speed(port, speed_req);
 
+	/*
+	 * Host Bridge resources may need to be scaled for targeted speed
+	 * otherwise link might not come up at requested speed.
+	 */
+	if (bus && is_rootbus && host && speed_req > bus->cur_bus_speed)
+		pcie_set_opp(port, host, speed_req);
+
 	scoped_guard(rwsem_read, &pcie_bwctrl_setspeed_rwsem) {
 		struct pcie_bwctrl_data *data = port->link_bwctrl;
 
@@ -154,6 +196,9 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	    !list_empty(&bus->devices))
 		ret = -EAGAIN;
 
+	if (bus && is_rootbus && host)
+		pcie_set_opp(port, host, bus->cur_bus_speed);
+
 	return ret;
 }
 

-- 
2.34.1

