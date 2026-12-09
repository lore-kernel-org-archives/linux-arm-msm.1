Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828003;
	b=2ma4giKqxKdfFhiHbq1ykRroMVZG1R9KjyNtLm/iSHGDw4iD36sEO6cbUxiIETO84ocR
	 SudRl7cWM+M35OlHhTAefmtB4a0ZgUhD3rx6sd0mvVesGbI+/hABo+BfgknmrnAZSyJJo
	 1UHavM48YBE9FgD68RsK736++9oTwZYgcXRBuM3WNFWQ9PHsrCT8M5hQ+pkL8yQoiDXE4
	 SzELV7op/rvZ6VctNzcA9UDRzaVVRAVEREmCKOtujdFwYT/GXukKhh0zo3Tkstv4q4znh
	 vZPeOn2t6cYCyxEBjeEONxWXZ0mlyt+3tul55D817fhcB3ik7Lo/mSzbzXjmNvdozBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X2wY4uA64IO3qKnBA5U3NEx6F7DAnmoO0CW9AVyT+W0=;
	b=GCXi0J9TudL0TnH58HuPSm9LHDXQLrV9krhifi5WFIKagFxUnhEyM1p6rAcRcojjs4zj
	 DJFkgoKBFks8g3t8goh8I0kwBs+IkjygVNi8nc+ObzsJloLEQou0IH1zDFFaXZdO+jOh2
	 qmZXsPIzVUuhOY9tvgBBgf6rmAX3dZ+4jcyy1I2GOOIdVgmi+ucF033EBGDdZBXs2/pYW
	 sJYfJK78A0Rde1tcGI3FUNA3KJ+Lk48gI2FVSRN+Wf49ZjEWQUiIUnVRz+QdLJM4R0/uh
	 t6UZZYY/NEvQLZbeUSjvtA2sLZmbDjWgSrjvAHa8YnPny7A0AW8u3DWWgmZFWIx/OBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGZApv+F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MP3nXyYL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC5560A2628
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC5560A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGZApv+F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MP3nXyYL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Eduog1658558
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:53:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=X2wY4uA64IO3qKnBA5U3NE
	x6F7DAnmoO0CW9AVyT+W0=; b=VGZApv+FCyHZjkC2sq1N3Kvm1DdGWnPMoJ92ek
	a/D1V27k6KZMFZMlYFqc6rUxdMbaP28GP8KKQRYUKLNVRgp3xYb4/dTUWRemam2Y
	3fEz90+yGS4EAiYBEo3CVgq9voKpV/4uSF2YldDWFzmz0oL/BawkUt3opnd0USyU
	c3rjoUnDPUeWuTnwL23QY8lbwr4cAjiiqjS5zgb7BX0kmm4RI1TrOXJ1tCNsQOmY
	Ok2wYQceHIyU2bgwyYBpyuQ5wUAF2xJtmIvycCVRQUMYR2y8tnO5Itj49ELxVjK4
	L9dRp/cvcWtMv75AKmBK+1tM18t92kzC6yjpn/tCklkvMo9A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv81xv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:53:21 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d846fd50aso25873321cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828000; x=1797432800; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X2wY4uA64IO3qKnBA5U3NEx6F7DAnmoO0CW9AVyT+W0=;
        b=MP3nXyYLVvXpZwnDo5O99fhmTwXL8Fwgt1kkU1v2wmW+8d/rmkhyhMXiGsc2a3qR7t
         kYHY0pFsRuDat7DO7h7o3foqWjVyXD/7bRZIwLq79Okcw+ojF4wmReYWo9By0FSaNBuZ
         E9YfUa4ZQlymEoAUOTKRdD1IebSEtRj6L4Jbt880geAuQ+HrbJf1Q3ZZG39rGl4bZVk/
         TAiyr+s7mJ+o8lSZmyPZRXW4e+etsMzsnoEMfh8vvu4NRdx498xWN8sUI94wqbzSmd1i
         8nm5dK2p/KaS35lPby2XhmYyyqdL06S3gPB2nRdG4vVnzc8hfhbzV1o/rGCeNERwoiiB
         25bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828000; x=1797432800;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X2wY4uA64IO3qKnBA5U3NEx6F7DAnmoO0CW9AVyT+W0=;
        b=R4vhYdZVxlMDKtl5b8vQy4WolDnRnpnVMjSHhcOIbViyJkv+fqwjpLXZDwl9zubI4W
         u0uLNSlac5rvkFcH4MbLpPsecTmlgLy8Kc781wumuTSNXfTZjXcCNmVjh615k8p9X+pI
         RelAGPhPrCdF/UZ5W9azQcMBwJ8dSYmOFERRnEKEu2i3zjK1a+XwEDf/vyPXmy2p5xID
         2zlC+FK1dzIoKTk9JcgTUAx2PpwjM4eY7Suefkpj/k44SZJGw0TWYOsLuHVPMlKqrlyL
         I4AhPOO9vHGn/VNEVew9vktVttBEFyPu1unGq5GBBARTokYRAKtkM1cm7XCkI0ACZxMf
         i34A==
X-Forwarded-Encrypted: i=1; AL+hErGvg0M/ECiASei43xdWeh+jDRovxBVXn4Gc226oDy9aWiJUn0QHuXOQ6sah9ub84xjWHONx5WMh8cm30E0q@vger.kernel.org
X-Gm-Message-State: APuU4Z82Alsjq7CBw8r2o1Hw92cFoZwGkzlVIQDPQu4bz8K2w8f5QLp7
	gX8RahwgN1qDuF0i3zTpbacOZeyt7OgqgG8TuMzRm8T3eu+2Wlpz7h+NfW822VPJy78qNGu3GKZ
	OPpRt5oLd9BmvoghHrvdmqE+BeAo8hj75Bte/z+hxjvPJwjrA4quOB33dKbjUvXtkgA9G
X-Gm-Gg: AZFdTZdaDM/rEiSVimUCgdXfcAsQzGStL18YGi1VZF4CBMgG99EBV7Dru0kL1qnAqQn
	3IVBqWHbb0SpPeMy/19sSFp+HVtbJC/ttOGFNT985XjEKnHkVmxNt0+HXhgmFFcEnm07l1NEa6G
	i30kBISXQ97AbPs7d6VckUBoaOgzJknBH9hLutjh79DO1ewqZoFeUazzXPGuxi3pj7HWllXeVKt
	L5gyO0M1woJA+9HEprlQxCgifARaeMd1gKlk3uOYJBdsJV8JCXhRTTZTm1/WyuMUqrQCudyckBl
	ySY2nq0QWog0s5M6UPDuIaBalhFOnNX3mKSnUFbyvY1ObCyqG9oQqRlazbaS52LEUN2Px/LBveA
	edlNI/IKsyCG0gsdVUMNPALJO+s5R4HkkN7xI265XFAZakBq+xq2Tks81UWhHII72NOLszs0Vrm
	Boxt3VckzLGLIWeDS7RvI/GPPgTMuYSMUpqxQr0fEY/SAhwL93Ri29gDv1Osk2oCZmZzPARp4bh
	f9w9wYR7ex6Tz4//K2nTNcCkIE8
X-Received: by 2002:a05:622a:58c5:b0:536:747c:3e9e with SMTP id d75a77b69052e-55e7da92cbdmr34309451cf.69.1796828000118;
        Wed, 09 Dec 2026 06:53:20 -0800 (PST)
X-Received: by 2002:a05:622a:58c5:b0:536:747c:3e9e with SMTP id d75a77b69052e-55e7da92cbdmr34309001cf.69.1796827999400;
        Wed, 09 Dec 2026 06:53:19 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:18 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v8 0/8] i2c: qcom-cci: Runtime capability detection and
 improved read/write
Date: Wed, 09 Dec 2026 15:53:14 +0100
Message-Id: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFprGWsC/3XQTWrDMBAF4KsErasgjf6z6j1KF7I0bgRNnFiJa
 Qm+eycuVF7UIARv0PcE82AVx4KVHXYPNuJUahnOFPzLjqVjPH8gL5kyAwFWBAg8pcLL6cJ9F5X
 XSoSggdHry4h9+Vqa3t5/84jXOxXe2vBY6m0Yv5ffJvmcLsVSCP1XPEkuOIDLElKnPYTXodb99
 R4/03A67eliz6oJVlyqxoG49U4psJ3WUW1wtea2cUXcIDpMEqOMcoPrxqVoW5k0cZ2TFsHkLAx
 scLPiSjRuiGeIyQfZQ5fsBreNw3p1lniH2TpjQrI2bnC35q5xR9xF6MEZOr7/h8/z/AMcsUgyN
 AIAAA==
X-Change-ID: 20260929-cci-imp-8ba384309942
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX6R6qVgdj69E3
 LmFsoyzAKVGPeu7dwh3+YqK3XIbSruufETp6G56DkRAMtoFL3fQzkuIHE/FfIyUY2tDeQOdHNCE
 9bMgWJjl2xNT/06I0C5FFRb6frkOZ2w=
X-Proofpoint-ORIG-GUID: IInGOa1sSk35nXrWTQqiMl5u7vkb7m76
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196b61 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HxIa07aWBeFBWw3B_pcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: IInGOa1sSk35nXrWTQqiMl5u7vkb7m76
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXzXj7PBAh/Jyc
 YhRjNrKV7pHWfbk96D1KwYtF+DEYC1Fm3RIBCA6kaKDjsOOgWaKCVLER+2uOHAhP11DHF3SMDAf
 f10hs0ibrNCPW9mp7cmg3rsE8g6GEKOdjXwCWmqP8EtetEFFSk/LGEOABqoH5EXuM3MVJwPwNsJ
 GABRDkV94kP+nk1W19T6JW8d3UwaHTqzZEN7iLJDzGFEPCPkgEmpkNYCUMA4Jvt/wpxvjf35fho
 KcZzlsvVXnz2eJ3bwjSbjw6zv7znoKQOYhatfLbu70Wt3VYpDxp8V3R8ay1/nrqX6b4PF3UGzua
 pXULEOUvjggLYPXqtgbeB2KvyxdcrtGemwNWE4BbwPwk3Nteg1r1cI1Sok3UUB2grCERNLWgUhK
 Tos0GpsVcbLN8WR95BP2aNNa+Rziis8MEkw6xlnOZVcQmi4hxJmiHcL+I6XKk1wNTqOw3A/OGVF
 pBP1X9MNOa2FxdN/83Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

Improves the Qualcomm CCI I2C driver read/write in different ways:

- Capabilities (queue sizes, max transfer lengths, supported I2C mode)
  are currently hardcoded per DT compatible string in a handful of
  cci_data instances. Replace the static per-compatible structs with a
  single version-sorted capability catalog resolved at runtime from
  CCI_HW_VERSION.

- The driver only supported single-command writes, capped at 11 bytes
  regardless of how much space the command queue actually has. Factor
  out the write-command queueing into a reusable helper and then add
  burst-write support, chunking longer writes across the whole queue
  instead of a single command's payload.

- The FIFO read path hardcoded a fixed 12-byte limit unrelated to the
  actual per-revision FIFO size, with a special-cased drain loop.
  Simplify the FIFO read/drain loop and derive the read-side limits
  from each revision's FIFO size.

- Add burst-read support using threshold interrupts, allowing reads of
  arbitrary size by draining the FIFO incrementally during the transfer.

Also add overflow and underflow IRQ reporting, as queue/fifo limits are
now derived from the hardware capabilities and exercised more
aggressively.

Unbounded writes, which refill the command queue while the transfer is
still in flight and so lift the queue-depth limit on the write side,
build on this series and will be posted separately.

Reads up to 4 KiB and writes up to the full command queue depth (451
bytes on this part) were exercised on an imx219 behind CCI v1.8
(128-word queue, 400 kHz).

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v8:
- New patch: release the interrupt in the probe error unwind, before the
  clocks are disabled, so cci_isr() cannot touch unclocked registers
  (Sashiko)
- Build the write command in a byte buffer rather than in host-endian
  words, iowrite32_rep() does not swap, so the command header has to sit
  in the first byte (Sashiko)
- Read limits: drop the unsubstantiated two-reserved-bytes rule, the
  payload is only prefixed by the slave ID echo. Allow 255 bytes on the
  revisions whose 64-word read FIFO is documented and leave the older
  ones at their current limit (Sashiko)
- Burst read: on error, wait for the halt/reset sequence to complete
  before returning. RST_DONE_ACK is reported as a read-done event for
  the masters in error only, so it ends their transfer without
  disturbing a healthy one (Sashiko, Konrad on v3)
- Burst read: mask the threshold interrupt before clearing it, so no new
  event can be latched after the clear (Sashiko)
- Fix the commit messages that described changes not present in the
  patches (Sashiko)
- Link to v7: https://lore.kernel.org/r/20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com

Changes in v7:
- Burst read: always wait for RD_DONE before returning, so a delayed
  RD_DONE cannot complete the next transfer early (Konrad on v3, Sashiko)
- Burst read: drop the per-master rst_done flag added in v5,
  RST_DONE_ACK is core-wide and cannot track a per-master reset
  (Sashiko)
- Burst read: fix the shared IRQ state handling, sample status/rd_done
  under irq_lock with a barrier before draining the FIFO, clear the
  per-transfer state after the queue validation, and zero CCI_IRQ_CLEAR_0
  before strobing the global clear command (Sashiko)
- Signal each master at most once per interrupt and only after its state
  has been updated, and take irq_lock for the CCI_IRQ_MASK_1 write in
  cci_init() (Sashiko)
- Link to v6: https://lore.kernel.org/r/20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com

Changes in v6:
- Rebase onto i2c/i2c-next, the patches themselves are unchanged. v5 was
  generated on top of two local runtime PM fixes that were not posted,
  so its base-commit could not be resolved and 3/7 did not apply (Konrad)
- Link to v5: https://lore.kernel.org/r/20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com

Changes in v5:
- Detect the hardware capabilities before requesting the interrupt,
  cci_isr() dereferences cci->data and can run as soon as the handler is
  registered (Sashiko)
- Burst write: give a transfer its own 500 ms timeout, the fixed 100 ms
  budget is shorter than the ~337 ms of wire time a maximum-size burst
  needs at 100 kHz (Sashiko)
- Burst read: strobe CCI_IRQ_GLOBAL_CLEAR_CMD after staging the clear of
  a stale threshold event, the clear never took effect without it
  (Sashiko)
- Burst read: extend the spinlock to the whole interrupt acknowledge
  sequence, which both masters share, and mask the one-shot threshold
  from the handler itself rather than from a second clear and strobe
  (Sashiko)
- Burst read: ignore the status bits that latched while masked (Sashiko)
- Burst read: latch the fifo depth on the first init only, re-deriving
  the threshold from the register on every runtime resume kept halving
  it (Sashiko)
- Burst read: do not wait when the fifo already holds words, a threshold
  crossed while the previous round was draining is discarded by the
  re-arm and would otherwise stall until the fifo fills up (Sashiko)
- Burst read: wait for an in-flight reset on the error exit, so a
  pending RST_DONE_ACK cannot complete the following transfer (Sashiko)
- Burst read: bound the drain loop by the remaining word count as well
  (Sashiko)
- Link to v4: https://lore.kernel.org/r/20261109-cci-imp-v4-0-4dc4095dd052@oss.qualcomm.com

Changes in v4:
- Reject an oversized write with -EINVAL instead of -EOPNOTSUPP (Konrad)
- Burst read: terminate the drain loop on RD_DONE instead of on the
  expected byte count, so the transfer is never left in flight when the
  last bytes arrive on a threshold interrupt (Konrad)
- Burst read: restore the short-read sanity check that was dropped,
  now comparing bytes read against bytes expected so it covers the
  threshold and the legacy path alike (Konrad)
- Burst read: disable the RD_THRESHOLD interrupt on the error exits as
  well, not only on completion (Konrad)
- Burst read: bound the fifo drain loop by the expected word count, so
  a bogus hardware fifo level cannot turn it into an unbounded loop
- Link to v3: https://lore.kernel.org/r/20261016-cci-imp-v3-0-5ee7ec1ea1a1@oss.qualcomm.com

Changes in v3:
- Reject a write longer than the advertised limit with an error rather
  than ignoring it. (Bryan)
- Build the command words with FIELD_PREP() instead of open-coded
  shifts, which also documents the per-opcode field widths (Konrad)
- Actually program CCI_IRQ_MASK_1, the RD_PAUSE bits were being ORed
  into the value written to CCI_IRQ_MASK_0 and so never took effect
- Clear the per-transfer status on entry and stop reinitialising the
  completion in the read drain loop, as RD_DONE can fire while the
  fifo is being drained
- Link to v2: https://lore.kernel.org/r/20261013-cci-imp-v2-0-6873326b44a3@oss.qualcomm.com

Changes in v2:
- Split the HALT_ACK reset fix out into its own patch (Andi)
- Fix a typo in the "Detect capabilities from CCI_HW_VERSION" commit
  message (Andi)
- Use GENMASK()/FIELD_GET() to decode the CCI_HW_VERSION fields (Konrad)
- Derive the number of masters from the DT i2c-bus subnodes instead of
  encoding it per compatible string (Konrad)
- Add burst read support via RD_THRESHOLD/RD_PAUSE IRQs
- Link to v1: https://lore.kernel.org/r/20261004-cci-imp-v1-0-227d12cb4829@oss.qualcomm.com

---
Loic Poulain (8):
      i2c: qcom-cci: Free the interrupt before disabling the clocks on probe error
      i2c: qcom-cci: Factor out write command queue programming
      i2c: qcom-cci: Handle and report queue overflow/underflow interrupts
      i2c: qcom-cci: Detect capabilities from CCI_HW_VERSION at runtime
      i2c: qcom-cci: Add burst write support
      i2c: qcom-cci: Extend i2c read limits based on CCI revision
      i2c: qcom-cci: Add burst read support
      i2c: qcom-cci: Build command words with FIELD_PREP()

 drivers/i2c/busses/i2c-qcom-cci.c | 560 ++++++++++++++++++++++++++++++--------
 1 file changed, 446 insertions(+), 114 deletions(-)
---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20260929-cci-imp-8ba384309942

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

