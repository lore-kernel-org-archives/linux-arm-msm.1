Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193598;
	b=Afd0AUTjIcRn/dhzPJX5MOJRS1j4guiFHMQOPyR8JrON/jiCMyPjIAeyjz4GyzHumLO6
	 ZTwq7AxDIJWDq6Dt16eE2Mtt7/q7euW/ynTHbwT5m3wFiD5Ge8kMoTMiK8d0a7j5eCeDg
	 mIx2hn7J5GHBR6gn8kJyO6gRCSVhM9cTQ+QzOu+0wDUKreqyUFWtm6EBDGiR8636+SR9p
	 kL3S0FofnaqubbDxg0JeXP6SvZx+8qBKjJ5OdwFSUv86zKxn0LhzzDH2EJud2tZZBO2Rd
	 5QO9STqfxoKeTfSDvBL8HmsXsknGhNJlUPOg6quNH8TNBR7x++ghWJAFmJjgK82nQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193598;
	h=DMARC-Filter:X-Envelope-To:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BsEafbLBJgmgR3KyL9ciwHxQmKLmd0m/LlTxlj9qD+8=;
	b=pLxsStZwRq6xMKrgMWTkuhzwhLq0VwY5eiwIWRLLP9QS0UyZ3MtLu81PeYgL1fmBP7/9
	 9ShoJr160HeRF2ELlamz9GLiNhDB71wtOo/BGeKoRLrnNnPJRRr5ekElQPU1xKQPwCBwu
	 MwAV1x0AO03Swm5GgEyBrnBcNsrvfWuJc2lPdRXxYY29AplJaxR3XVmsi4G/M0puenFe+
	 +xzYCqo5AfxnJYG1GiBXLmTzqyiTYjq9ZzW+saoLPjmVA3+UxY4oQajanuzhjV6bjLxUe
	 sY51HW3N+7Q7BmCyDM1LCHwCqKFBzAryP0PSSk5qeTd/SWEDASuyOflLfJRaD51NesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=farias.me;
	spf=pass smtp.mailfrom=farias.me;
	arc=none smtp.remote-ip=95.215.58.226
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD215606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 20:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD215606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=farias.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=farias.me
X-Envelope-To: linux-arm-msm@vger.kernel.org
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4a759c1075b2b2c9;
	Sun, 13 Dec 2026 20:26:35 +0000
X-Mizu-Trace-ID: 4a759c1075b2b2c9
X-Migadu-Flow: FLOW_OUT
From: dev@farias.me
To: linux-media@vger.kernel.org
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-arm-msm@vger.kernel.org
Subject: iris: H.264 encode on SM8450-class Iris2 (VPU2, HFI gen2) cold-resets the SoC on the first frame
Date: Sun, 13 Dec 2026 14:26:19 -0600
Message-ID: <20261213202621.158194-1-dev@farias.me>
X-Mailer: git-send-email 2.56.1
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

Hello,

I am bringing up the iris driver on an SM8475 phone (ASUS Zenfone 9). It
has the same video core as SM8450 ("waipio"): Iris2, VPU2, HFI gen2
firmware vpu20_4v.mbn (video-firmware.2.4, the ASUS-signed build; other
builds are rejected by TZ with -22). The platform data is based on milos
(vpu2 ops + gen2) with a new "qcom,sm8450-iris" compatible. Decode works
well: H.264/HEVC/VP9 are bit-exact against software, and ffmpeg
h264_v4l2m2m runs at 1080p.

Encode does not. With gst v4l2h264enc (NV12 or QC08C input, 640x368 or
1280x720) the session opens, all properties are accepted, and the internal
buffers (ARP, BIN, COMV, NON_COMV, LINE, DPB, VPSS) are queued. START is
acknowledged by the firmware on both ports. As soon as the first raw
buffer and the first bitstream buffer are both queued, the whole SoC
resets. With raw buffers alone queued, nothing happens.

The reset looks like it comes from outside Linux:
- no kernel message: netconsole's last line is the bitstream queue
  command; no SMMU context fault (a fault handler on the iris domain is
  never called) and no watchdog bark;
- RAM is not kept (the console ramoops stays empty), and the screen goes
  black instantly, then straight to the bootloader logo;
- the PMK8350 PON reason registers are the same before and after it, so
  they cannot say what kind of reset it was.

Things that I already tried, none changed anything:
- Iris2 internal buffer sizes from downstream msm_vidc (mainline's were
  already equal or larger), and all buffers allocated 2x larger;
- clock: forced to the lowest OPP, and also 444 MHz with the maximum
  bandwidth vote;
- HFI_PROP_PIPE (4) and HFI_PROP_QUALITY_MODE as downstream sends them;
- LLCC vidsc0 slice activated and HFI_BUFFER_SUBCACHE sent;
- not setting HFI_BUF_HOST_FLAGS_CB_NON_SECURE (0x200), which the waipio
  firmware headers do not define;
- waiting for the START acks on both ports before queueing any frame;
- a non-zero timestamp on the first raw buffer;
- encoding on a fresh boot, with no decode session before;
- low battery while charging at 2 A, and 41 % on a 500 mA port.

All IOVAs are in 0xde000000-0xdfc00000 (dma_mask 0xdfffffff). SIDs are
0x2180/0x2187 with mask 0x400, as downstream. CP memprot is 0/0x25800000
plus 0x01000000/0x24800000 for non-pixel. The power-on sequence matches
downstream __power_on_iris2, including the MVS0 GDSC hand-over to HW
control.

A few questions:
1. Has encode been validated with the upstream driver on any VPU2 + HFI
   gen2 target (milos?)? Does the waipio-generation firmware need
   something from the host for encode that newer firmware does not?
2. Could the firmware's first encode touch something that ends in a
   hypervisor or TZ fault instead of a reported SMMU fault on SM8450-class
   SoCs? For example the non-pixel/pixel stream split discussed in "media:
   iris: Migrate iommus to iris sub nodes", or an access through a SID
   that Linux does not map (downstream also lists 0x2184, 0x2181 and
   0x2183 as secure context banks).
3. Is there anything that downstream programs only for encode (registers,
   NoC/QoS, a resource command) that the mainline driver does not do?

The work-in-progress branch and the full HFI traces (properties, commands
and buffer packets up to the reset) are available if useful.

Thanks,
Martin Farias / dev@farias.me
