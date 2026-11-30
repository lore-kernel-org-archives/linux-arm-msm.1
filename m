Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022738;
	b=E2Y7OzIXT44FF9Fj2FeiFYCWf/QP2DARI/mN7r/nPDSBgajtdLk3Pb++w0m300lngnSD
	 8d8U+yVB7MMLz2FKh6p7uavVYt7K4fXpGtIPLIfnxGE4hzCBTZqyZ5kVkirn8ViHUGf7B
	 TgQ9O9lBB5V7FoqZoJaUrlCcKidQrFhDSOxsHuhbbe9gfHXWRc5mxya4t6ZD1Q7VuxnS9
	 7qvS7GF2a7tkfb5GQ56GNY6guA2/re7K/d8IF1bFSEwTHsIE8kvAgGLUuaeAhut5V4kGE
	 wApUEdgpEQUWW+3IPjobap2N9QEThXN7iNOmEMeP3w6xhy+mPJGUgZ/VZjt6IAduijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sygLDfbn3XoeRqVArjqpRfIgExTY3+or7ZHgT1I5u+I=;
	b=0DuPU0t6YQ8T2exV3NADmOoBQV89useCO9OuWOVKj5UgFknIz/t18EtzQVeIhdn7TMKp
	 y7WGV/K7ilxdQgMwvsGz7jfAZjkZWf+UeKwRaFk+B5zClu2z6Il0G+G2lLAuuFvZjkfiM
	 pk8nalQDXJ4HpiNx0ZXpu2tVsYRDfVK5Mx943+mLkOBHZa9VHmI6gW6O6kzUl2KI+hKB4
	 ObJvpDeQ2GfklM0Naxdsq2wKMfIjmJ+qBEFk9jT+cXIPA8t446QY83V+F2I6AdRkPrOJs
	 Yxyia0K/n4zc+PLmqAyrkHrEmSsgjk52Qs8pr8HQrditYq27xEamwH0kJK9OCBZ7qwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dRBRs5Mt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4mgnBey;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CDC606A68B
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CDC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dRBRs5Mt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4mgnBey
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GHgr2653263
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=sygLDfbn3XoeRqVArjqpRf
	IgExTY3+or7ZHgT1I5u+I=; b=dRBRs5MtpKczx11mfXvBZ1a/FdHGTQFBQ89F6v
	PFWsE1eaSrFifQ4NCJx4qxj8msoV++JZL8Agi9zjKMdoWVwolyFijGs8RCehLzLX
	Z96EyqOxZDPpF/BigRFVKme9/xwRnPHv/eB1jtgAkTatJYu3wV5cs7W6GuZX0ohq
	+ImDRYYZu3EukVJ3mLjM5bIEqFw4oyE90463wu9HwEs3NXYBAgq2fOhuj+0N8rjx
	jbMH1KrpehlFBVHLzATIp+bWG9JLVduOWqjR+qcuYncVluSZOoP6q7aBETpEzoaw
	+nUb3rO/RTcNhGZJQtEwyw+GJztfHieaEq+5Db4bsV7uhdhw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnendkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:14 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b7614e9762so7202218b3a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022734; x=1796627534; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sygLDfbn3XoeRqVArjqpRfIgExTY3+or7ZHgT1I5u+I=;
        b=C4mgnBeylVcEOR3zfUECBCJRYcbkO0bFgKYeQSDs/GWfwSzNXTpv1SorSNy7l0Yst5
         GLLURmb4BM+1Fm0ghX0bmxUM2N41bMrUReOC37a8IdzLLD9Jj1pEKiuaePGD7J/UXXGm
         rqcnPflAKyvylarGPGP61wWhqMIJZBLQkcbRbshKutU9qR95rorHW8gcHhaImiU7WgtE
         16Y8/rW+b+oc0kf/kfD0D7APJsfIYxRUvdlknM68y/Mr62AOAmGtSGZ0MkPm6pF6CZ1e
         eJZg4AICeebsVBK+34Wdt6Vev4NqEkgSxfm0nD23r3vyY/sZqBtwyqNS5CdqGNOPZBlw
         MTpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022734; x=1796627534;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sygLDfbn3XoeRqVArjqpRfIgExTY3+or7ZHgT1I5u+I=;
        b=tDkaR8JIHhsPPwhDkqOEFNMeNcyNvOt4PpFTsAj2FQkAXicA9Mdt61x65rGH0goh2w
         5aZdd1aTjUFGItqHmzivoCXqOt2akZ3RYvzUiOWILe8aGnKw/3OMPslDP3kr97/6Oie0
         sCNsr5cpKoStzs5FYoWQSMZEcLQELe03JXn+na69Cgz3rz6UderLmDqVkDAPskaOL7C5
         77wi+hZf9DiSXjvgLuQ+BrNJFdGYCwi7ecEEq8wn7Q6ITgc22yGqE519IQkNfsC3nSvZ
         ndR1Oa1nyyI9bHqGNmMN9/JTF+yxzjng7qrN+9SGxWpkGhVObUQ536QW9aRcLLHABu+h
         YUcg==
X-Forwarded-Encrypted: i=1; AL+hErHqhzGEAfBzu0XHfZJDNfOpXZ1ogLbtWButBA4qOLhcCX3k6WnlWMUY78yxrRtBm4J3LwbRYpqM6bctpjAC@vger.kernel.org
X-Gm-Message-State: APuU4Z/xb6jOKI31c9M42lPK97YCmJXxvIKDN4UFps2VVos239n8binU
	Iew6p+2MFIj7wQMu+VUR0LzKrHTY/MQoM8pZ73xXLlw2v5cW39oOLWVBQ6rimOdIgwR0eU7yY9G
	3HUB6xlIQsIHJJeCv1QuD61Q3tbZMjCBLUBFNZcCXvu8QgfZEkQb8FQEdJsu+iqnxYEsm
X-Gm-Gg: AZFdTZf7CgOdEQ1+MTm4BvvmD1VgquFFc8JrcQ2YMBI1awRVcFqU5Aq+B+t5MRSziHg
	FEnAo6usaMySVn5SawkV+3mN7/OZiqe7BaBYU7eA1LbPIwcbQk2xa2LJGwqIJ3NmqS81mP1cl+C
	zG8zZretw8gGfF1ImkT+YYE4PyYsxiem0wyqVV7dv6ihbyO/1BeN4LtaeWtfX+He6x/Zk7ibgrQ
	XT+Su8O07G1DmN5u+Tv5SY6B/zFt8gEoi95LBn2yFHC0LBu8KNdzgPyFjYmJbwk5x/BdSnygkbO
	Ux1TpEBx1rXaSJW+6rsuf6iGml9CD0pTFODe02RssXHqVrRetvoEcRBX/lP1ZU5TxB7sNgMobns
	TUMjiVrmejIIwhavQlX5BrGdRjH3EXU8R29bbtE9b4CfFMXqImlJ/JBJ1L1utHntPr0ITsyuh0w
	GZpjV/Sk62/zDVFN7cDC466ibF0fUoPo2eOEc=
X-Received: by 2002:a05:6a20:258f:b0:400:ecc1:7454 with SMTP id adf61e73a8af0-4014da59faemr36040338637.59.1796022733217;
        Sun, 29 Nov 2026 23:12:13 -0800 (PST)
X-Received: by 2002:a05:6a20:258f:b0:400:ecc1:7454 with SMTP id adf61e73a8af0-4014da59faemr36040283637.59.1796022732529;
        Sun, 29 Nov 2026 23:12:12 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:11 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH v2 0/8] Coresight: Introduce Qualcomm QDCP support for
 QECP-owned trace blocks
Date: Mon, 30 Nov 2026 15:11:28 +0800
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKIhDWsC/42NQQqDMBBFryKz7kgmxQa76j2KizSOdaAaTYy0i
 Hdv6gm6+fA+n/c3iByEI1yLDQKvEsWPGfSpANfb8ckobWbQSl+IqEYZl+Db5Bhn5wec2U3YsV1
 SYOyq2qnKaiJTQzZMgTt5H/Z7k7mXuPjwOc5W+rX/eVdChQ+y5qxa7Spjbz7Gck72ladDmQOaf
 d+/dA9i4s0AAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022725; l=19256;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=ojHQMKbNiA88WcV6zTwrXPNrxeRGCFEHh7eVvtAEcJQ=;
 b=IuxgGylt4iDdRmYRtMMfnBu9Ib5I3L46yM6fBE7Y7WsyhsCLtg7D5zg8Et3m2WC5SdMonsPW2
 4sD3ZbO499RAwzTVYJ2A926oTrbtkIQ+HO3qbhDPogFpNHdy6LHpJPK
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: RmDGdUzahahyv7chV_8Z0yfQExJAkfHV
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d21ce cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=imvR-yks2cB7LR-dPo8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX9Twekh0zGNHo
 7LG05UNtHZisBqW7OnC9YYNI7A3vloe3sFUiQ7EYWrcBnxKLbF3Rly+1MAKAps4E2DO4GIudl2u
 hY7+ABBjFNhvEgjbxv5U8BXOyk9aPtzkC62T/CcvIprsUFDkAu8RnLfq3Rg5ELU8olqVRzhOgL4
 LLj8gFy21RFCP2SPGfyDLOE2VyXiPIN0XSY32SASOQKVd3IPTvUwiHseXY7SAAbsjANZQ8yzU/2
 o79aIaB0at+MMK0h9KtWsG7MCdBAbiNF0LuIAFfQg/X+tJcSBbW/i+Rv7OpLhABrVPOgAtZKMkN
 S6SmjY01XxamdvT5mciYsNskyqiHFMwIywaUDRfXo9OhVf+dJd5pfiH579rcXReGdtouX1E65fP
 9m8JxFh03o6BM+28zo+cxfY8X5uBfi2z5lDghSoavujUMxESLeknGEd5JDeNDBzBjWvyz7XU/bn
 rStO3C6EzoadclfnzEg==
X-Proofpoint-GUID: RmDGdUzahahyv7chV_8Z0yfQExJAkfHV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX4f6rWFq/DVpM
 5ckZU2YN23PWjwG5CCIO4wtOZGSBOtYFs/nh/aaFNxiaKxJAa1gnJ2Y9UlTgj2gaqQnYv21Mxq/
 FLK5tuNXOU8T7Fu7s3YFTocVS5+T+P4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

On Qualcomm Hawi/Maili SoCs, part of the CoreSight trace hardware is
owned by the Qualcomm Embedded Co-Processor (QECP), a separate on-die
processor running its own firmware: an STM (System Trace Macrocell)
source, a TMC (Trace Memory Controller) configured as an ETR (Embedded
Trace Router) sink, and the internal funnels/replicators that connect
them. Their control registers are protected by hardware access control
and cannot be accessed from the AP (application processor, the cores
running Linux).

Linux asks the QECP firmware to configure, enable and disable these
blocks over the Qualcomm Debug Control Protocol (QDCP), a QMI service
carried over QRTR like other Qualcomm firmware services. What stays with
Linux is what it can access directly: the STM stimulus ports, written
for trace data, and the ETR trace buffer, allocated in system memory and
read through the TMC device node as for any other ETR.

This series adds a QDCP client library, a driver for the QECP-owned STM
and a driver for the QECP-owned TMC, so that a QECP-owned STM -> ETR
session works through the existing CoreSight sysfs interface.

Design
------

Control path (QDCP, QMI over QRTR) and data path (hardware):

  AP (Linux)                                 QECP
  ----------                                 ----

  sysfs / char dev
        |
  +-----v------------+  typed   +-----------+  QMI/QRTR  +-------------+
  | QDCP STM source  |--------->| QDCP      |            |             |
  | QDCP TMC (ETR)   |  API     | client    |<---------->| QECP        |
  +------------------+          | library   |            | firmware    |
                                | (soc/qcom)|            |             |
                                +-----------+            +------+------+
                                                                |
                                       programs STM/TMC ctl regs,
                                       ATID filter, internal routing
                                                                |
  Data path                                                     v
  ---------
  STM stimulus   +-----+   (QECP-private funnels/    +---------------+
  aperture ----->| STM |----- replicators, no DT ---->| TMC (ETR)     |
  (AP writes)    +-----+      node, not visible)      +-------+-------+
                                                              | DMA
                                                      +-------v-------+
                                                      | etr_buf       |
                                                      | (Linux memory)|
                                                      +-------+-------+
                                                              |
                                       AP reads via /dev/<tmc> (sysfs)

 - QDCP is a client library under drivers/soc/qcom/, next to the other
   Qualcomm QMI helpers, selected by the drivers that use it. Each device
   creates its own QMI client with devm_qdcp_client_get(); the client is
   released after the driver's remove callback, so a driver can still
   stop its block from there. The library is not a CoreSight device and
   has no devicetree node.

 - The library API follows the protocol. Requests shared by every source
   or sink take its type: qdcp_source_set_atid(),
   qdcp_source_{enable,disable}() and qdcp_sink_{enable,disable}().
   Configuration specific to a block type has typed requests:
   qdcp_stm_set_port_mask(), qdcp_stm_get_param(),
   qdcp_tmc_etr_configure(), qdcp_tmc_get_param() and
   qdcp_tmc_{begin,end}_read().

 - The QECP-owned STM has its own driver, coresight-stm.c is untouched.
   It reads STMDEVID and STMSPFEAT2R through the firmware for its number
   of stimulus ports and fundamental data size, and writes trace data to
   the stimulus ports through the generic STM framework.

 - The QECP-owned TMC driver is a separate module, coresight-tmc-qdcp,
   built on a small set of TMC helpers exported for it, the same way
   CATU builds on the TMC driver. The generic TMC code only gains three
   preparation patches with no functional change. The driver reads DEVID
   through the firmware and selects the configuration specific handling
   from its configuration type, as the TMC driver does; only the ETR
   configuration is implemented, other configurations fail to probe.

 - QECP-internal topology is not modelled in DT: there is no node for
   the funnels/replicators between the STM and the ETR, since CoreSight
   only needs a logical source-to-sink path to build a session.

Devicetree and firmware identifiers
-----------------------------------

 - Each device has a SoC specific compatible, qcom,hawi-qecp-stm and
   qcom,hawi-qecp-tmc, Maili using the Hawi compatibles as fallback.
   One TMC compatible covers every TMC configuration, which is read from
   DEVID, as for arm,coresight-tmc.

 - reg describes the real register regions: the STM control registers
   ("stm-base") and stimulus ports ("stm-stimulus-base"), and the TMC
   registers. The firmware identifies each block by the base address of
   its registers, so the STM source ID and the TMC ID are taken from reg
   and no identifier property is needed. The access-controlled regions
   are never mapped; only the stimulus ports are.

 - The QMI service, version and instance used to reach the firmware are
   fixed for a SoC and the same for every QECP-owned block, so they are
   part of the driver match data (service 0x453, version 1, instance 32
   on Hawi). They are only used to look up the server.

 - Because firmware controls the blocks' clocks and power, the bindings
   describe no clocks, clock-names or power-domains, and the drivers do
   no clock handling or runtime PM. The TMC binding keeps the usual ETR
   properties (iommus, arm,buffer-size, arm,scatter-gather).

Register ownership
------------------

                            AP (Linux)          QECP firmware
                            ----------          -------------
  STM stimulus aperture     owned, mapped,
                            written directly
  STM control registers     read over QDCP      owned, access-
  (DEVID, SPFEAT2R)                             controlled from AP
  Funnel/replicator                             owned, private, not
  routing                                       visible to Linux
  TMC-ETR control registers read over QDCP      owned, access-
  (DEVID, AUTHSTATUS, FFCR)                     controlled from AP
  TMC-ETR trace buffer      owned, allocated,
                            read via sysfs
  TMC-ETR RRP/RWP/STS       read over QDCP      owned, returned over
                                                QDCP on request
  Block clocks and power                        owned, controlled by
                                                firmware only

QDCP is the only channel to the firmware-owned state; there is no direct
path and no fallback.

Sequences
---------

Enable, a trace session start (CoreSight enables sink first, then source):

  CoreSight   QDCP TMC     QDCP STM      QDCP          QECP
  core        (patch 8)    (patch 6)     library       firmware
     |            |            |            |             |
     |--enable--->|            |            |             |
     |  sink      | alloc/reuse etr_buf,    |             |
     |            | compute paddr + IOVA    |             |
     |            |--qdcp_tmc_get_param---->|--FFCR, STS->|
     |            |  (no pending flush, no  |<---values---|
     |            |   memory error)         |             |
     |            |--qdcp_tmc_etr_configure>|--SG mode--->|
     |            |            |            |--buffer---->|
     |            |            |            |--FFCR------>|
     |            |--qdcp_sink_enable------>|--start TMC->|
     |            |            |            |<---ok-------|
     |<--ok-------|            |            |             |
     |--enable------------>    |            |             |
     |  source                 |            |             |
     |            |            |--qdcp_source_set_atid()  |
     |            |            |  qdcp_stm_set_port_mask()|
     |            |            |  qdcp_source_enable()    |
     |            |            |            |--set ATID-->|
     |            |            |            |--ports on-->|
     |            |            |            |--start STM->|
     |            |            |            |<---ok-------|
     |<--ok------------------- |            |             |
     |            |            |            |             |
     |   trace flows STM -> (QECP-private routing) -> ETR -> etr_buf

  (SG: scatter-gather, FFCR: formatter and flush control register,
  IOVA: I/O virtual address, ATID: ATB trace ID.)

Disable and readback (source first, then sink):

  CoreSight   QDCP TMC     QDCP STM      QDCP          QECP
  core        (patch 8)    (patch 6)     library       firmware
     |            |            |            |             |
     |--disable--------------> |            |             |
     |  source                 |            |             |
     |            |            |--qdcp_stm_set_port_mask()|
     |            |            |  qdcp_source_disable()   |
     |            |            |  qdcp_source_set_atid(0) |
     |            |            |            |--ports off->|
     |            |            |            |--stop STM-->|
     |            |            |            |--clear ATID>|
     |--disable-->|            |            |             |
     |  sink      |--qdcp_tmc_begin_read--->|--flush and->|
     |            |            |            |  stop TMC   |
     |            |--qdcp_tmc_get_param(RRP/RWP/STS)----->|
     |            |<--values------------------------------|
     |            | validate, sync etr_buf  |             |
     |            |--qdcp_sink_disable----->|--disable--->|
     |            |            |            |<---ok-------|
     |            | stop confirmed? no -> keep etr_buf pinned and retry
     |            |   on the next enable, open() of /dev/<tmc> or removal
     |            | yes: release etr_buf    |             |
     |            |            |            |             |
  userspace reads trace from etr_buf through /dev/<tmc>, as for any ETR;
  closing it ends the read (qdcp_tmc_end_read) before a running session
  is resumed.

Lifecycle and safety rules
--------------------------

 - Firmware DMA into etr_buf is the main hazard. etr_buf is the buffer
   firmware may be writing into, and Linux clears it only after
   firmware has confirmed the TMC stop. If a stop is not confirmed,
   including a failed or timed-out enable request that firmware may
   still have executed, the buffer stays pinned: it is not freed or
   replaced, and the stop is retried on the next enable, the next open
   of /dev/<tmc>, or device removal. If firmware never confirms, the
   buffer is left allocated at removal rather than freed under possible
   DMA. The ETR is also stopped on shutdown, so that firmware does not
   keep writing into memory after a reboot or kexec.
 - The ETR is not enabled while a flush from the previous session is
   still pending or a memory error is reported, and it is flushed and
   stopped before its pointers are read.
 - The read/write pointers returned by firmware are only used if the
   ETR was enabled with the buffer and they lie inside it; otherwise
   the buffer is reported empty instead of leaving the previous capture
   readable.
 - The STM stimulus ports are only written once firmware has confirmed
   the STM is enabled, since firmware controls its clocks and power.
 - If firmware does not confirm an STM stop, Linux still marks the
   source disabled (the CoreSight source disable op cannot fail) and
   logs a warning. The trace ID is then kept allocated on removal, so
   that no other source reuses an ID firmware may still be applying.
 - Unbinding through sysfs is not supported. An enabled trace path and
   an open device node both hold a reference on the driver module, so
   the devices are always idle when a driver is removed.
 - No lock is held across a QMI transaction wait. A QMI reply that
   omits its result TLV, or the value TLV of a parameter read, is
   treated as a failure.

Sysfs ABI
---------

No new CoreSight-wide sysfs ABI. A QDCP TMC exposes the generic ETR/TMC
attributes for buffer sizing and sysfs mode enable/disable, except
trigger_cntr, as the driver does not program TMC_TRG through the
firmware. The QDCP STM exposes a read-only "traceid" attribute, like
other CoreSight sources. Userspace reads trace data through the same
/dev/<tmc> interface as for every other ETR.

Known limitations and scope
---------------------------

 - If QECP firmware resets while a session is active, Linux is not
   notified and does not reprogram the STM or ETR; trace stops until the
   session is disabled and enabled again.
 - The STM stimulus write path checks the firmware enable state without
   a lock, like coresight-stm.c checks the mode, as the packet callback
   is notrace and can run in atomic context.
 - QDCP-owned ETRs have no panic handler: the control registers are not
   accessible from the panic path.
 - Not included, and deferred until a platform needs it: the TMC ETF/ETB
   configurations (the TMC driver is structured for them), perf mode,
   STM hardware events, other QDCP sources such as TPDM and OCLA, and the
   TMC READ firmware data-copy command (the AP reads the ETR buffer
   directly).
 - The enable/disable requests are not modelled as a power domain: they
   start and stop the blocks' trace function rather than changing a
   power state, carry data (trace ID, port mask, buffer addresses, FFCR)
   and read state back, and follow the CoreSight path lifecycle rather
   than runtime PM.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Changes in v2:
 - Dropped RFC prefix.

 - QDCP provider replaced by a client library (Krzysztof): v1 had a
   "qcom,qdcp" platform device with QMI connection child nodes, and
   consumers referenced a connection through a qcom,qdcp phandle. The
   provider has no resources of its own and QDCP is part of each device,
   so the qcom,qdcp binding, the phandle, the provider list and the
   device links are gone. This also removes the race between
   devm_qdcp_get() and provider unbind, and the use after free on an
   open STM device after a forced unbind through the device link
   (sashiko).

 - No firmware identifiers in DT (Krzysztof): qcom,service-id,
   qcom,instance-id, qcom,version, qcom,qdcp-source-id and
   qcom,qdcp-tmc-id are dropped. The QMI connection values are taken
   from the driver match data; the block IDs are the base addresses of
   the register regions described in reg, which the firmware uses as
   identifiers.

 - SoC specific compatibles (Krzysztof): qcom,coresight-stm-qdcp and
   qcom,coresight-tmc-qdcp are replaced with qcom,hawi-qecp-stm and
   qcom,hawi-qecp-tmc, Maili using them as fallback. The $nodename
   pattern and qcom,num-stimulus-ports are dropped.

 - QMI request lengths fixed (sashiko): v1 passed sizeof() of the
   request structure as the encoded length, which is shorter than the
   encoded message as each TLV adds a 3 byte header, so most requests
   would have failed with -ETOOSMALL.

 - TMC patch split (Suzuki): three preparation patches with no
   functional change, then the QDCP TMC driver as a separate module, so
   that the generic TMC code has no QDCP branches and does not depend on
   the Qualcomm QMI stack. The shared helpers are exported in the patch
   that first uses them.

 - csdev_access (Suzuki): both drivers provide csdev_access methods that
   warn and return 0 instead of leaving desc.access zeroed, so no
   generic helper has to be skipped. A firmware backed accessor does not
   fit the current callbacks, which take no device context, cannot
   report a failed request and are called under spinlocks, while a
   firmware request sleeps.

 - ETR: flushed and stopped (TMC BEGIN_READ) before its pointers are
   read, resumed after a read with TMC END_READ, not enabled while a
   flush is pending or a memory error is reported, buffer configured in
   the order buffer mode, buffer, FFCR, and AUTHSTATUS checked at probe.
   The pointers are not used after a failed enable and are checked
   against the buffer, the buffer is reported empty instead of keeping
   stale metadata, freed on removal once the stop is confirmed, and the
   ETR is stopped on shutdown (sashiko).

 - STM: trace ID set before the stimulus ports are enabled and the STM
   started, and cleared last when it is stopped; number of stimulus
   ports and data size read through the firmware; unused hardware event
   support removed. The stimulus ports are only written once the
   firmware confirmed the STM is enabled, a failed enable is followed by
   a stop, removal no longer disables the source behind the CoreSight
   core, and the trace ID is released after the device is unregistered
   (sashiko).

 - The TMC driver is generic over the TMC configuration, with only the
   ETR configuration implemented, so that an ETF can be added later.

- Link to RFC: https://lore.kernel.org/r/20261119-introduce-qcom-qecp-feature-v1-0-b1a730d2c57a@oss.qualcomm.com

---
Jie Gan (8):
      soc: qcom: add QDCP client library
      coresight: tmc: split ETR buffer sync from hardware state readback
      coresight: tmc: factor out common ETR probe initialisation
      coresight: tmc: move trigger_cntr into its own attribute group
      dt-bindings: arm: qcom: add QECP owned CoreSight STM
      coresight: qcom: add QECP owned STM driver
      dt-bindings: arm: qcom: add QECP owned CoreSight TMC
      coresight: tmc: add QECP owned TMC driver

 .../bindings/arm/qcom,coresight-qecp-stm.yaml      |   76 ++
 .../bindings/arm/qcom,coresight-qecp-tmc.yaml      |   83 ++
 drivers/hwtracing/coresight/Kconfig                |   34 +
 drivers/hwtracing/coresight/Makefile               |    3 +
 .../hwtracing/coresight/coresight-qcom-qdcp-stm.c  |  614 +++++++++++
 drivers/hwtracing/coresight/coresight-tmc-core.c   |  118 ++-
 drivers/hwtracing/coresight/coresight-tmc-etr.c    |   78 +-
 drivers/hwtracing/coresight/coresight-tmc-qdcp.c   |  734 +++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h        |   20 +
 drivers/soc/qcom/Kconfig                           |   10 +
 drivers/soc/qcom/Makefile                          |    1 +
 drivers/soc/qcom/qcom_qdcp.c                       | 1118 ++++++++++++++++++++
 include/linux/soc/qcom/qdcp.h                      |  120 +++
 13 files changed, 2946 insertions(+), 63 deletions(-)
---
base-commit: e8017d29067fd1310a65c3494ce1a1b492adbac6
change-id: 20261119-introduce-qcom-qecp-feature-f59c05a21179

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

