Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507923;
	b=dlXFQ0yHkagOp3VjepwJYaBRdbWgIRUG1uMg4pM63vC1lRdf229/ZZUguUMuhK1z2QAV
	 F7jqqRCJyD1oQyddAvKV6IIRwJAWgHSYCWRP/p7ttRLxvAU74BKJk7bl9nF3xQybzag7S
	 7hTIFlQnaptdxzgqKwWVvgRFY4jJaSiiBKpZ/ZqEstT9jZ/x8owi/eFD6moBgosJzlwQM
	 vyFvPAC74klr/sjTCgiOXkpzHX8xnq1SUsr29RVPyMEMAKuKj+f8WYT6hO+hFagxOLEbG
	 4SzLuwgtuoOeD+aViN9/Vyw/TCsdFyVFqHdgZt6JtmbYvhdo4Vo7Js+6qKQdL4LkYNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
	b=SLwExMTzXLTSM4SBKICUTUG7AjHL4/8MyUbc6IMJlQ+jsUlWY6ABJGCEWho3fF7du5Sf
	 YhV+Gr+ICXSa48UbVEMGOLB0jLRPm3Rdzxi5DoWtT96XU8RHLTYlyxJR7bNJ5cTzk7aQd
	 R/C0G05ceDDsetjNIV5g1tq6+IPnJ0OIzMDSxop5IZKw3PbizwmG10c7PzdRuXywM9Hgv
	 R+3aAUFyCTnabVaenLlBjd3UXPhnUp7IUPDMaHh3wPevavGcQhxarwO/QaRajRUDERgkF
	 TrEi+xseGyEOF1K806um6xO01i1a/IEN1nm4HF5kWOEVYavbdQe07eWNDo9oI1s0ipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2hxdx9+;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20ECA606A684
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 01:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20ECA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2hxdx9+
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6078650b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507921; x=1799112721; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
        b=y2hxdx9+TFeC4QPTDPikajPsZk0oR26BJvJtzLqJG9MxQGY8HLTg4iseFACXBz5NHX
         PJtsVyoi9eNGk//KcQ3q0Nbwiv5PD9nXvJ02DGLNAQJ6EnD+SLdYawb7L6V7TOruWcmB
         rdK93bjJRm6V5KLXMk+XHJFLJ7mA+6F08LUzxDteuL/KXWRYwq7euY1+PofnNOAO312q
         qyiV3oMJHfqgxo4rEwUhrndCYPCHREDe3anGO7IOQw25EM/smraD6IxfuC5R7LqfszZh
         7BAMZDfYAYkabP8hCCQXtxToutRh/ZjIVQeCKR07DexkWbXTA4S0kdWRlpFt6fXIXe6J
         IE4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507921; x=1799112721;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
        b=E4rsBcqHRZl5lRCl518oywd+9ouHCp6ZRtneE8NbyI0CFJdqZA1Ln5P8jj8Op3H93O
         v9wWpDS8Y6mjxsvkZOpo6uaYgsoLT4Woof0qBJIArYzL9nEC8OIh4chtBKTuPtThacO6
         Z8fACOidII/3dX9Bj8moUJaYZGWzObJafmgCjuCVRP9KGH1yZSwOpGodqDuUlMbWTiut
         VSTm2IgUk6pvH+1cGwPJevoZi0obAkNkub3LxSJ0eEWyluTo+0K7oVRkS313e6qGpc8x
         aA3/D/FsEj7I0n9CB5eHrYi4/a5a9HOraJ2WY1P6zlOl7tJtuGFV0hEFQXtSLZLlAtje
         pn5g==
X-Gm-Message-State: AB4q+uFI8VBbMlIXwoM2LF1aOH/oFGGnoAFvIQVO8QbsOUuMZiGrhJ7B
	GNvOYFp3bksDUp5dM9HFNFJ4hnrDyl+1Bw4+36dI5rjpz7D0IPJxzMXD
X-Gm-Gg: AZFdTZc98evqV1SbXW8k/DfYh6v7Si3vTDqJ7GBASg0qmBxeG7nOwNr2nudX0G48pVF
	ZMlS6lJeyE+9M0Yyzjd7QjDM4qUmmfxwFUhCNnGof2MDlwnWczr63UyTwQLMhxykyezhtU8nQje
	HUtdrI4SLXqeBXbqkWo/QHTvuBZ/xnewNid28IJGVD+J1Minh75yQtHdgzROJjhaDyc3iuGUFpZ
	0DlHtvwXk1BjS47k0foEyouwql/EoXasP7Oy+BgTHvrak9M0wGSgBnffW5c/zvd3H0bjY//t3sn
	QYDPYefjTpYGU1jZN0tcvtj3iSuj3BYS6HjqGVHYrGg8duMy7bGLeTNvGfkiFH47bNmKFSJQaQA
	ad4PsENUgcWgJ8drAkyMxFsovPC/civgZHbqt1I59iSIJz2Rb5tIXMkEibt2vcY8laOAybx3RAS
	MO6A9WhoGdn+431qCdX7C0TXuE5AbjFryaMMlsGVURKk/Na+8KdJ2k3WvWMkFtXG/Jgjv6Rbljp
	01yGW46P9PD3H1g6wTekhMXypGNeLK0/1DWPHno9dlEPB+q/5vC0YMj2EsYmWhvE+oIdhqxqikc
	t9QN8KbCvuG4jPpGAf5oCl1pDUhMr9qXNSLYrTdxlCdUIzFFYj7s8nZx7y3k5lmKEEVdlE/MRRv
	FSDubgHeb5/W9iDmDJCLKxQG8BodlWf40OjqO83vx
X-Received: by 2002:a05:6a00:b52:b0:8f2:3cd9:c2fe with SMTP id d2e1a72fcca58-8f274c0a284mr17299596b3a.4.1798507921222;
        Mon, 28 Dec 2026 17:32:01 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0efesm21000174b3a.56.2026.12.28.17.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:00 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH v2 0/5] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Mon, 28 Dec 2026 17:31:38 -0800
Message-Id: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAHoNM2sC/02NQQ6CMBAAv0L2bE1bCC2e/IfhUMoCayyQFomG9
 O9S9OBxksnMBgE9YYBLtoHHlQJN4w7ylIEdzNgjo3ZnkFyWQvKCObKGmTbMLNeFLkotS5Vz2P3
 ZY0evo3WrvxyezR3tkgLJGCgsk38fs1Uk79eV/91VMM5UpVE3qlN5xa+9M/Q428lBHWP8AHgRS
 cu0AAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2471; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=9fLgdlUFRqh3NlUG7Lhg4Q3IB7uuTqJpOPwAgWJFGO4=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvL1q/noJLeGyDJkVIkxphzrWXj/753mR5vK+2Vyam
 YEGS2d1lLIwiHExyIopsuxU+vw1MKPw8h3hxnUwc1iZQIYwcHEKwETCfzEy/Cu3mbWZq+XIibyF
 DtpbHuu67vgc5MfcZKx03axgEUPubYb/bnEz9k7kFr5wbtvcTKOcB/elPv7w33f1wC2Vw0r/qi8
 /4QUA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

---
Changes in v2:
- make qcom_pas_ops.get_rsc_table optional and check for it in
  qcom_pas_probe
- add a fix for commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote
  heap into remoteproc IOMMU domain")
- Link to v1: https://patch.msgid.link/20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com

To: Sumit Garg <sumit.garg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Srinivas Kandagatla <srini@kernel.org>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
To: Arnd Bergmann <arnd@arndb.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: iommu@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-remoteproc@vger.kernel.org

---
Chia-I Wu (5):
      firmware: qcom: make PAS get_rsc_table optional
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      misc: fastrpc: skip remote heap with iommu passthrough
      remoteproc: qcom_q6v5_pas: fail early without get_rsc_table
      remoteproc: qcom_q6v5_pas: get_rsc_table is optional with iommu passthrough

 drivers/firmware/qcom/qcom_pas.c           | 15 +++++++++++++++
 drivers/firmware/qcom/qcom_pas.h           |  3 ++-
 drivers/firmware/qcom/qcom_scm.c           | 17 ++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/misc/fastrpc.c                     | 10 ++++++++++
 drivers/remoteproc/qcom_q6v5_pas.c         | 23 +++++++++++++++++++++--
 include/linux/firmware/qcom/qcom_pas.h     |  1 +
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 8 files changed, 79 insertions(+), 7 deletions(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

