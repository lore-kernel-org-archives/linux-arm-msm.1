Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643977;
	b=Rkskvny4wiIjT1KV32QAYPkG5GANWDD+86QVwTLKalEtuSU0eUn1tFRJK92e6pOyt6U8
	 KILLMWJxDl1WBqO49Qx/1/NOk7eK8HKnvbXuJ8Qg/eNeqy0vonY7CTg7PjW3G/ZUcZ30e
	 3PkERDS2/fsxFvBhnqNubmm+2H0yFnQJxvFbrnrYGG6QwYRpjWgSG4g8yL64aP0P5FY3H
	 9s5GEPE6CRD6RtqWJwJ7JCrZ4QHX/kyqQdUvFJX2CdSlxkYOVoell9mZ2QU7taFNSMp6P
	 6dfhZ6TykJ5h4JvmZzhgT7XHKSsKu2fO0LFK+K0LNlD91Y5qhlXPa+8KivFtYbIH+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+XUd63MM4D/Uu7WO/TtppgNHgfGgjzDeVtSjkivRdoo=;
	b=BoQQtKZCBiImkZ3fpoVaVJcHSeQRqD1Wcbkfw+gjuxkvuufWnnpBJDDzKtvbl9E20Zjm
	 lICtdkaHwPWqku+XF4r3qeYGWN70Egbvo2jErKtCRb6WferUaoCIJ3RgnfRM6Cx1ApIx9
	 KqGqnX/55pSd2rkZNcLz01Y6Tk4q8PnQmrLLvb1x2zklWArfTJc+irUb+t99i2zvsCFv7
	 /5BxrAVZDRs55iydwKtmQGSrZRa0PUDs3fduez9Q0kuupDpW+txrrjd/6mbzoWDMqCfQ3
	 vqiJ1/SgBeuqB4kmF+6nz9q8ja11cd3nfCTHygICq0VS665S9RR/OJo2wba2rirSbyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVgzux2V;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E946606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 15:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E946606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVgzux2V
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so53043755e9.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643975; x=1799248775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XUd63MM4D/Uu7WO/TtppgNHgfGgjzDeVtSjkivRdoo=;
        b=wVgzux2VcOxgSLtQTtjp4KYR4du8HcWtWEYjr8SbDKnLo5TJ0020C1YVmXMGpu0xF3
         8JiOE4VGg4v6EAWH2KNdtZj+n0Zy1wwMtz8wtOfCgpt8OyBmRrvTp+99MY6jXuKNEYVV
         PDQQGEfEdkXxMBuCvUwpmB6WAZQXwVv34xlAnHQJ4/OktamDaZXElT1FlRKE/AU6snwp
         waxu72bvfKjBIIliRcroNkUp4C/N+7xqg2FLeXHBgLRI1aAhThAflLiAdS47kGyw+a6p
         7jNQS4OipvhGaKvcQXzTfIj/fzETnEVVkRRYB11gv36z0aSRI2wmkXf3xUK667LbeQMS
         chHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643975; x=1799248775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+XUd63MM4D/Uu7WO/TtppgNHgfGgjzDeVtSjkivRdoo=;
        b=1RGUa4utg7XzO8xGf7lYmEaj3BCaIHbThmtmEkIQIOCC5JT04u3e2gO6zD/WMG6kQo
         +rKu3AWW/6/C3K5qmGdXorxTvTe0RTGRS44h5e5gsxz6nG5D7CtHazwzTDBLE431jXZK
         Q7mbH/6g4uP6gtlgaRAqWSZ/JYoNJEZK+MI1koa8WLd51V1iiamcCW2/sne057f+o9I4
         AqCWrx1x0o1Bjo1CkXfW5poe+cvtEC7N0OP0eiVQTSsSejqbmUXcxZWRFeL1btLBsdRx
         477+qIAPaS+VKmMRJBRBXwPZtVxc4cu7VedjsXOGAFZAlMUzi9sFrxcnf8ec0qbzhXNx
         724w==
X-Forwarded-Encrypted: i=1; AL+hErHCEWIH8XfcPRHVmmKwQF74WL+MFO6BCr3sjG4uBJ+Q/PIh/wY8d8J13rBqJYUIxbYHmSxO/nm+iCr4hULS@vger.kernel.org
X-Gm-Message-State: AB4q+uGoXZziZfZf9hbeCxqxPZc1ej9VqN+LkJRDiPuull4lTlhFxFpJ
	ggcbWZPTfJEHNIrzPXDQHdw3nELJ9fqnFwc7LnCoCB+ucoq9o4NGgg9q
X-Gm-Gg: AZFdTZeIa47uc0+LW2Gk7RmiGyG5PU/yOYkjGpbk0ZID4ULvBe4zks3q+ltgDvPVykd
	Rq4DrZa7ddW8O1HH7w2UyOmh7uc48vsPRrSXOkA/dUrKaak872XqKKc02aSbuF9J3YjSvOze8Di
	edzHj3qQNFabltrnqAPsW7d3MZkZfiDXt9ym0jHbI8zgQKDzj05AB0R7Gyk8lXzQoAva12EuQcX
	fK/S+qXqhcuhxFINp8SGJztJvqgqCek64hRGvzZtSrLqjhBJRoQmzCcdJgdSbSt0EbWFiehTYbS
	qWk26UBA/87J5uNFfbnIa7IMm5ZQVab5CuHCqiIhrYj4ufF2CHhw5JrrCObtoZ2CwBFRX6oesiN
	hWW93LP/rBIyT4l7uBdgUwVm2wuATfROU/cmZ1Nz1XvcM7zlHy4BJ0Povc/spnB1+qxoukVQNa3
	XNdmH1vyEc4Z387kzTKrZXlG8DmU1H54Zpu9A2KC9HWw+1C6KNIvXNRep6na02/5CkLJUuKlR31
	GhHDoDVoyY09I3sWGv5tBJXO5wnzLZgQWjfBUT1hwMvjeSQ8tOU0PMEOQsZgOGYG0QhdDlRCCWg
	5l2eGFd+75PBCj1FF6h6i9WDQlaQOV1B12TBSnHMbRy7fezlQtWRlFBsB31xg8H/cWrQmy8BwOZ
	HTGPx4oGyhU7SQSmDx4NuxM8CTSefZVUWE86S
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr403832995e9.9.1798643975370;
        Wed, 30 Dec 2026 07:19:35 -0800 (PST)
Received: from JakeStone ([72.251.215.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm727553375e9.1.2026.12.30.07.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:19:35 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Philipp Weber <kernel@phwe.de>,
	Amit Bashan <bsnmyt594@gmail.com>
Subject: [PATCH 2/2] samples: qmi: Make room for the longest data response
Date: Wed, 30 Dec 2026 17:19:03 +0200
Message-ID: <20261230151903.464729-3-bsnmyt594@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151903.464729-1-bsnmyt594@gmail.com>
References: <20261230151903.464729-1-bsnmyt594@gmail.com>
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

The sample creates its handle with TEST_DATA_REQ_MAX_MSG_LEN_V01 as
the size of the receive buffer. That is 8456, the length of the longest
data request, a message that goes out. The QMI messages that come in on
this handle are responses, and a data response has the two elements of
the request, the data and a name, and a result in addition, which takes
7 bytes: it can be 8463 bytes long.

qmi_handle_init() adds room for the QMI header, so the buffer has 8463
bytes for a message of up to 8470. kernel_recvmsg() stores what fits,
and a response whose data and service name together are longer than
8440 bytes loses up to 7 bytes at its end. If the sender wrote the
elements in the order of the table, what is lost is the end of the
service name, the last element. qmi_decode_message() does not check its
reads against the length it is given and takes the missing bytes from
behind the receive buffer. data_write() compares the data only and
does not notice.

With 4 KiB pages a buffer of that size comes from the page allocator as
a block of four pages, and the bytes behind the 8463 are part of that
block, so nothing of another object is read. With 16 or 64 KiB pages
the buffer is a 16 KiB slab object, and the same holds. The access is
out of bounds all the same. Generic KASAN reports it:

  BUG: KASAN: slab-out-of-bounds in qmi_decode_basic_elem+0xfa/0x290
  Read of size 1 at addr ... by task kunit_try_catch/...

The tag-based KASAN modes work in 16-byte granules, and the buffer ends
one byte before a granule does; by the code they would report the read
too, unless only one byte is missing. KFENCE cannot report it: with
4 KiB pages it does not take an allocation of this size, and with
larger pages the bytes that are read lie in the buffer's own page.

Give the handle the length of the longest data response instead. By the
tables no other message of the sample is longer. The request's length
stays where it is used for sending.

Tested with a KUnit test that includes the sample's source without
letting the module initialise, and with the sample's calls of
qmi_handle_init() redirected to a function of the test that notes the
size and returns an error. The test runs the sample's probe function as
far as its qmi_handle_init() call, makes a handle of the noted size
with the real qmi_handle_init(), puts the longest data response into
the handle's receive buffer, cut to the buffer's size as
kernel_recvmsg() does, and decodes it from there as
qmi_handle_message() does. Without this change it gives the KASAN
report above on UML, and only the first 248 bytes of the decoded name
are the ones sent; with it there is no report and the decoded response
equals the one sent. On x86_64 in QEMU with KFENCE instead of KASAN,
the read is not reported without this change, and the decoded name is
wrong in the same way. The sample's object was compiled for a module
build with W=1, for arm64 (defconfig) and arm (qcom_defconfig) with the
sample enabled, and for x86_64 and i386 with its dependency on
ARCH_QCOM widened to COMPILE_TEST for the check only. The module was
not linked. The sample itself was not run: no hardware with a QMI test
service was available.

The short buffer was found with the help of an AI assistant
(Anthropic's Claude): a program written by Claude Opus 5.6 compared the
receive buffer of each QMI handle in mainline that decodes messages
with the longest message in its tables. Claude Mythos 5.2 wrote this
patch, its description and the test, and Claude Opus 5.6 reviewed
them.

Fixes: 842891be96bd ("samples: Introduce Qualcomm QMI sample client")
Signed-off-by: Amit Bashan <bsnmyt594@gmail.com>
---
The decoder patch at [1] makes qmi_decode_message() refuse a response
that the buffer has cut inside the service name. With [1] and without
this patch, data_write() then gets the decoder's error for a response
that it accepts today. [1] names this buffer in its description; this
is the fix for it. The two can be applied in either order.

The test is not posted, because the problem was found with AI
assistance (Documentation/process/security-bugs.rst); the maintainers
can have it. The test ran on x86_64 only (UML and QEMU), so with 4 KiB
pages; for arm64 and arm the sample was compiled, not run. sparse and
the tag-based KASAN modes were not run.

[1] https://lore.kernel.org/r/20261230125328.142311-1-bsnmyt594@gmail.com/

 samples/qmi/qmi_sample_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/samples/qmi/qmi_sample_client.c b/samples/qmi/qmi_sample_client.c
index 94173b82ae31b..988da5c00154b 100644
--- a/samples/qmi/qmi_sample_client.c
+++ b/samples/qmi/qmi_sample_client.c
@@ -36,6 +36,7 @@
 
 #define TEST_PING_REQ_MAX_MSG_LEN_V01	266
 #define TEST_DATA_REQ_MAX_MSG_LEN_V01	8456
+#define TEST_DATA_RESP_MAX_MSG_LEN_V01	8463
 
 struct test_name_type_v01 {
 	u32 name_len;
@@ -461,7 +462,7 @@ static int qmi_sample_probe(struct platform_device *pdev)
 	if (!sample)
 		return -ENOMEM;
 
-	ret = qmi_handle_init(&sample->qmi, TEST_DATA_REQ_MAX_MSG_LEN_V01,
+	ret = qmi_handle_init(&sample->qmi, TEST_DATA_RESP_MAX_MSG_LEN_V01,
 			      NULL,
 			      qmi_sample_handlers);
 	if (ret < 0)
-- 
2.53.0

